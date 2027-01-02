Take a countably infinite list of pairwise disjoint sequences of
distinct points, each indexed by the natural numbers and converging to
the same point. Suppose that for every such list one set converging
to that point can keep a tail of infinitely many of the sequences. Does it follow that one can keep a tail of every sequence?

This asks whether $\alpha_{1.5}$ implies $\alpha_1$. A related question
replaces the hypothesis by $\alpha_2$, which asks to keep an infinite
part of *every* sequence. Since $\alpha_{1.5}$ implies $\alpha_2$, a
positive answer to the second question settles the first. Dow’s theorem
in the Laver model gives both implications. Under the continuum
hypothesis both fail.

### Where the questions separate

After adding $\aleph_2$ Cohen reals over a model of the generalised
continuum hypothesis, the first question has a positive answer and the
second a negative one.

Here is the part of the proof that uses $\alpha_{1.5}$. Work in a
countable space and fix the original rows. Specify at most $\aleph_1$
infinite subsets of individual rows. Colour the points with countably
many colours so that every specified set sees every colour infinitely
often. This is possible by the covering number of the meagre ideal.
Include the first row among the tests. Make a new row for each colour
$i$ by taking all the points of that colour in the first $i+1$ rows.
Capturing tails of infinitely many of the new rows now gives one
converging set meeting *all* the specified tests infinitely.

There are still $\aleph_2$ tests to handle. Arrange the approximate
answers in a sequence of length $\omega_2$, each answer dealing with
all the earlier tests. A property of the Cohen extension gives a
countable family of traces of this sequence. Each trace contains
arbitrarily late answers. Whenever countably many sets each meet
every trace, a single answer meets all those sets. The first clause
ensures that each trace almost contains every row. By a diagonal
choice we get a set almost containing
every row and almost contained in every trace. If this set failed to
converge, the same traces would expose a failure of convergence in one
of the approximate answers.

### What can vary in ZFC

The [two transversal dichotomies](https://topologybyexample.com/journal/00123/) ask when making
a converging choice after every thinning of the rows guarantees a
stronger conclusion on the original rows. One requires a choice on
every row, the other on an infinite set of rows which may vary with
the thinning. Together with the five $\alpha$-properties they leave
eleven candidate profiles. Nine already occur in ZFC. The answers to
the two questions above determine exactly which of the other two
occur.

For example, when $\alpha_4$ holds and $\alpha_3$ fails, the partial
dichotomy has to fail. Can the full dichotomy survive? It can, even
in a form that permits overlapping rows and asks for tails of all of
them. The main ingredient is a maximal almost disjoint family with a
selection property of its own. Given one infinite subset of each of
countably many distinct members, shrink each subset to an infinite
set so that no finite union of members meets them all. A coding
argument reduces the number of tests in each of countably many
groups of rows to less than the dominating number.

The [row ideal realisation theorem](https://topologybyexample.com/journal/00122/) supplies the
largest spectrum when the pseudointersection number equals the
continuum. In every case, every profile which occurs at all occurs
in a countable Hausdorff Fréchet–Urysohn space with exactly one
nonisolated point.
