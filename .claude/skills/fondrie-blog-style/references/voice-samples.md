# Voice samples

Sentences quoted from Will's posts, grouped by what they demonstrate. Links, social handles, and footnote markers are removed, and `[...]` marks a cut. Imitate the shapes, not the content. Don't reuse a sample sentence in a new post.

Sources: xcorr (2019), waffle fries (2019), static models in Percolator (2019), why I joined a biotech startup (2021), R packages in Python (2022), my year in books (2023), collaborative writing with LaTeX and GitHub (2024).

## Openings

> Over the years, I've written quite a few papers, grants, and other kinds of documents using LaTeX; and like most things in science, these documents were rarely written alone.
> In this post, I'm going to share some of the tips I've accumulated for writing with collaborators using your text editor of choice, git, and GitHub.
> Please note that this post assumes you're familiar with GitHub, git, and parts of the contribution workflow (pull requests, merging, etc.), and already know how to write and compile a LaTeX document.

> In 2021 I did something I never thought I would do: I joined Talus Bioscience, a Seattle-based biotech startup, as their Senior Data Scientist.
>
> Two months in, I have no regrets.

> As a data scientist working with biological data, the programming language I use on a daily basis is Python. However, I sometimes find myself needing to use an R package, such as those provided by Bioconductor.

> My family and I love to eat at Chick-fil-A. While we will forever miss the Chick-fil-A Cow Calendar (which was sadly ended in 2018) we have enjoyed their new rewards program. This short post is entirely about getting the best value from it.

> I thought it might be helpful to share my, hopefully spoiler-free, thoughts on the books I've read over the past year or so.

## Stating scope and assumptions

> This post will assume that you're comfortable programming in Python and that you're familiar with the Pandas, NumPy, and Matplotlib Python packages. Additionally, I'll assume that you have some familiarity with R programming, since you're reading this post.

> As you read, keep in mind that this is my experience, which may or may not reflect your own; after all, I'm writing from a privileged position and this post contains nothing more than my own thoughts and opinions. With that disclaimer, let's jump in.

> In this post, I hope to provide an intuitive understanding of what xcorr means and its implications as a score function today.

## One-line paragraphs

> Naturally, I had to know.

> And that's it!
> You're ready to go.

> There are other approaches though!

> Why are talking about writing LaTeX?

## Owned opinions

> I have nothing against Overleaf---in fact, I think it is a great tool---but using it removes me from my favorite text editor and out of the Git+GitHub ecosystem that I've become accustomed to for software development.

> With a little planning and a few rules, I think that GitHub can actually make for a pleasant collaborative writing experience; after all, folks use it to write code collaboratively all the time!

> The thing is, I am of the opinion that the goal of postdoc training is ultimately to land a permanent position somewhere---or in other words, to move on from being a postdoc.

> My suggestion is then, don't do a postdoc unless you have another good reason for doing so, such as essential training that you will receive.

> Alas, I was disappointed.
> This book follows the development of BTK inhibitors, a recent blockbuster drug for chronic lymphocytic leukemia.
> However, it makes little effort to delve into the scientific developments and almost wholly focuses on the companies' financials---either stock prices or who the investors were.

> I feel that I may be a bit harsh, because of the direct comparison to "The Billion-Dollar Molecule." The book itself is ok---it is relatively short and does contain some useful lessons to learn---but there are better books to read for someone like me.

> Why is this the case? I think it's largely because the xcorr score function penalizes unmatched ions between the theoretical and acquired mass spectrum.

## Admitting limits

> A question you may ask is: "How similar do the dataset I want to analyze and my training dataset need to be in order to get good results?" Unfortunately, there is not a straightforward answer to this question. Instead, I would advise that they be *as similar as practically possible*.

> Unfortunately, your mileage with this analysis may vary---the results may be different for other locations and if discounts from combos were considered.

> The one caveat I'll note is that critics did take issue with accuracy and lack of detail in the book, but I'm certainly not able to comment on these criticisms either way.

> However, I find that this is rarely worth the trouble of setting it up.

## Questions and callbacks

> Each sentence should be written on its own line, no matter how long the sentence is.
> Why?
> When you start reviewing changes, only the sentences that were changed will appear in the git diff.

> What should you put in the README?
> At a minimum, I suggest specifying software dependencies and how to compile the grant.

> Doing so unlocks a lot of nice features---a place for the discussion of the revisions, line by line comments (you did follow #5 right?), and even emojis to help with review.

> This sounds like a good candidate for README content, right?

> Working at an early stage biotech startup means I should learn more about the business and history of biotech, right?

> My question is, which is more restrictive?

## Humor

> ## Part I: Applying for faculty jobs is... um... *fun*.

> At this point you might be laughing (I would be).

> In a way, doing a postdoc is a bit like joining the worst paying startup that you know is going to fail in a few years---often only to join another one afterwards.

> While I lean toward that outcome, the worst case is that I'll have gained valuable experience without having stayed a postdoc... forever.

> It may not seem like much, but if you're like me, this helps the postdoc dollars go a little further.

> My only disappointment with the book is that the epilogue wasn't long enough!

## Explaining with a reason and an example

> A Makefile contains rules to build specific targets---in our case, this is ultimately the compiled PDF of our document---and captures the dependencies that are required to build these targets.
> Including a Makefile in your repository that defines how to build your document makes it easier for everyone to compile it exactly the same way, every time a file changes.
>
> Here is an example Makefile that I often start from:

> While these equations may look intimidating, fortunately their explanation is fairly straightforward.

> In a nutshell, Percolator learns how to combine different features from your database search results to better discriminate between good and bad PSMs.

> The important point of this tip is not how exactly the references are managed, but rather that the expectations for how they are managed are clearly communicated to everyone contributing to the document.

> For example, when I was a postdoc, the Noble lab maintained a giant `.bib` file that everyone used and was responsible for adding new reference that they needed.
> While this lacks some of the niceties that reference managers like Zotero provide, it is effective and everyone can instantly add the references they need.

## Walking through steps

> Now that you know what static models are, let's walk through how you can create and use a static model of your own.

> Now that you have your training dataset (which I'll just call "train.txt"), it's time to train a new static model with Percolator. First, open your terminal and navigate to your training dataset file. Then it's as easy as running one of the following commands:

> Now for the fun part: let's run MSstats without leaving our Python session. Just like if we were using R directly, we first need to import the libraries that we'll be using.

> Assuming that a collaborator has all of the necessary software installed, compiling the document is as easy as typing "`make`."

> The good news is that it is easy to run Percolator in its standard, dynamic mode and compare that performance to using the static model.

## Bold lead-in claims

> **Startups are risky, but Talus isn't.** I think that startups likely fail because of (1) technical issues with their product, (2) a poor market for the product, or (3) failure to raise funds effectively. I saw all of these as low risk with Talus.

> **Startup culture is specific to the startup.** After meeting with Alex and Lindsay a couple times, I knew that Talus' culture would not demand the stereotypical startup lifestyle. Yes, we work hard to achieve our goals, but not to point of exhaustion and burnout.

> **Critically, PSMs that are used in the training dataset should not be evaluated with the resulting static model!** Evaluating PSMs that the model was learned from leads to over-optimistic results and, as a result, inaccurate false discovery rate (FDR) estimates.

## Footnotes and credit

> [^1]: Most of these tips apply to other markup languages, like markdown, re-structured text, and typst. I just chose to write about LaTeX because I find it is the most popular for writing papers and it is often the most painful to collaborate with.

> [^2]: Shout out to Bill Noble, my postdoc advisor who's process inspired many of these tips!

> [^1]: I have no regrets doing my postdoc: Bill was an excellent mentor and it was there that I gained the skills to do what I do today.

> [^2]: I quite like [Revisionist History](https://www.pushkin.fm/podcasts/revisionist-history).

> For me this is most often the excellent MSstats R package from Meena Choi and folks in Olga Vitek's lab.

## Recommendations

> Are you responsible for hiring people?
> Read this book!
> This is probably the most recommended book on hiring these days and I agree with that recommendation.

> I'd definitely recommend reading this one if you have any role in managing people or projects.

> It is short and easy to read---I read it in a single sitting---but it can save you so much frustration and headaches.

> I enjoyed the book and wouldn't hesitate to recommend it.

## Endings

> In this post I've shared some tips about my workflow for writing LaTeX documents with others on GitHub.
> I hope that it helps you on your writing journey!
> If you enjoyed this post and want me to write more like it, consider [buying me a coffee](https://www.buymeacoffee.com/wfondrie) to let me know.

> That about wraps it up. I hope that this post was helpful and has provided some insight into how xcorr works. If you liked it and want to see more things like it, please let me know!

> Hopefully, you now know what a static model is in the context of Percolator, as well as how to create and use them. If you want more details on situations when static models can be beneficial, you should definitely check out the manuscript. Also, if a detailed post on how Percolator works sounds interesting, please let me know.

> I've written a lot of words for this post, but I think my decision really boiled down to this: I joined Talus because I believe in the company's technology, mission, and founders.

> Since I always get a spicy chicken sandwich and fries anyway, I'll now redeem points for the fries instead of the sandwich.

> Anything you would add or remove? Disagree with my opinions? Let me know [...].
