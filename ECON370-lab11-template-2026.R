
## ECON 370 LAB 11: ANALYZING TEXT DATA

# step 0: preliminaries --------------------------------------------------------

## libraries
## ** you will need the libraries tidyverse, tidytext, and tm

## file path 
## ** set your file path so that you can save your graph

# step 1: load data ------------------------------------------------------------

## the data set ECON370-NBER-labor-public-papers.csv contains information on...
## ...all NBER working papers published between 1986 and 2024 in the Labor Studies...
## ...and Public Economics programs. Adapt the code from earlier labs to load it


# PART I. TOPICS AND SENTIMENTS ------------------------------------------------
# PART I. TOPICS AND SENTIMENTS ------------------------------------------------

## in this part, you will make a graph similar to Figure 2 in Hassan et al. (2025)
## i.e. a horizontal bar graph showing topic-specific sentiment scores 

# step 2: tokenize -------------------------------------------------------------

## adapt the code from Lab 10 to tokenize the abstracts of labor+public papers
## remove stop words and words that do not contain any letters (e.g. "2008")
## call your resulting (word-level) data frame micro_words
## what are the most common words, after you remove stop words?
## which of these words represent research topics?


# step 3: get net sentiment scores ---------------------------------------------

## the code below calculates net sentiment scores using the bing lexicon
## review the code to make sure that you understand every line
## then extend the code to merge the scores with the original data frame 
## create a data frame micro_sentiments with paper-specific scores

## word counts (to normalize net sentiment scores by abstract length)
word_counts <- micro_df %>% 
  select(wp_number, abstract) %>% 
  unnest_tokens(word, abstract) %>% 
  count(wp_number) %>% 
  rename(word_count = n)

## calculate bing net sentiment scores normalized by abstract length
bing_scores <- micro_words %>% 
  inner_join(get_sentiments("bing"), join_by(word)) %>% 
  count(wp_number, sentiment) %>%
  pivot_wider(names_from = sentiment, values_from = n, values_fill = 0) %>% 
  mutate(sentiment = positive - negative) %>% 
  left_join(word_counts, join_by(wp_number)) %>% 
  mutate(sentiment = 100 * (sentiment / word_count))



# step 4: topic sentiments -----------------------------------------------------

## the word_sentiment function below calculates the mean sentiment score...
## ... for abstracts that include (one of a) particular (set of) words

## extend the code to calculate the sentiment scores for a range of topics
## your code should generate a topic_sentiments data frame that...
## ...lists topics (identified by the first key word), scores, and Ns (#s of papers)
## present scores for at least 6 topics, each represented by at least 100 papers

## summarize your findings in a horizontal bar graph 
## your graph should include at least 1 topic with a negative sentiment score
## topics should be ordered from most to least positive in the graph 
## (along the lines of Figure 2 in Hassan et al., discussed in lecture)

## save your final graph as a pdf

word_sentiment <- function(df, words) {
  pattern <- paste0("\\b(", paste(words, collapse = "|"), ")s?\\b")
  df %>% 
    filter(str_detect(abstract, regex(pattern, ignore_case = TRUE))) %>% 
    summarize(n_papers = n(), mean_sentiment = mean(sentiment))
}

word_sentiment(micro_sentiments, c("education", "school", "student"))
word_sentiment(micro_sentiments, c("tax", "taxation", "taxes"))


# PART II. INNOVATION ----------------------------------------------------------
# PART II. INNOVATION ----------------------------------------------------------

## in this part, you will attempt to identify innovations and emerging topics...
## ... by looking for trigrams that came into existence and then became common

## to do this, you will split the data into an early period and a late period
## you will then identify trigrams (i.e. three word sequences) that...
## ... *never* appear in the early period but are common in the late period

## some of these will just be turns of phrase (e.g. "highlight the importance"), 
## but the approach will generate a list of potential innovations for you to consider

# step 5: define early and late periods ----------------------------------------

## define cutoff_year as 1995, the year that separates the early and late periods
## then define early_df, a subset of micro_df including years up through the cutoff
## then define late_df, which includes papers from the later years



# step 6: tokenize into trigrams -----------------------------------------------

## adapt the code from above and from Lab 10 to tokenize abstracts into trigrams
## define two separate data frames: early_trigrams and late_trigrams

## use separate_wider_delim() to split each trigram into word_1, word_2, and word_3
## (do not delete the original trigram variable though!)

## define variables sw_1, sw_2, and sw_3 indicating if each word is a stop word
## drop trigrams where word_1 or word_3 is a stop word (you can try varying this)

## also drop duplicates - keep one copy of each trigram per abstract
## for the late period, restrict to trigrams that appear in at least 10 papers/abstracts
## define a variable indicating the share of abstracts that include a given trigram
## suggested approach: use count(), then define the share as n / # of papers


# step 7: identify "new" trigrams ----------------------------------------------

## merge the early_trigrams and late_trigrams data frames 
## generate a new_trigrams data frame containing trigrams new in the later period
## sort these by their relative frequency in the late period...
## ... to identify new phrases that became common in later years

## what is the most widely used new phrase? 
## what else do you notice about the list of new trigrams?


# step 8: graph your results ---------------------------------------------------

## create a list of papers that contain the most common (in later years) "new" trigram
## use this to create a data frame summarizing the share of papers, by year,...
## ...that include the new trigram in the abstract
## make a graph of the evolution of the use of this term over time (by year)
## save this graph as a pdf to upload to gradescope






