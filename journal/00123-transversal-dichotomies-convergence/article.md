Suppose each row of an array consists of distinct points tending
to the same limit. Thin each row any way you like, keeping
infinitely many points in it. If you can always pick one point
per row and still converge, can you go back to the original array
and keep nearly everything?

### Why the domain matters

The **full transversal dichotomy** asks to keep all but finitely many
points in infinitely many of the original rows. For the **partial
transversal dichotomy** we start with a weaker promise. After each
thinning we can pick one point in each of infinitely many rows, and
the rows we use can depend on the thinning. We then ask to keep an
infinite part of each of infinitely many original rows.

The rows in these questions are pairwise disjoint and countably
infinite. The choice must converge to the common limit in each
case. The two questions give precisely the extra conditions needed
to go from $\alpha_2$ to $\alpha_{1.5}$ and from $\alpha_4$ to
$\alpha_3$, respectively.

### What a description of convergence buys

Code sets of points by marking indices in a fixed enumeration.
This turns a family of sets into a subset of Cantor space. One
possibility is to mark the sets that converge. Another is to mark
the sets that stay outside some neighbourhood of the limit.
If either family is analytic, the full transversal promise lets us
keep tails of **all** the rows. All Borel families qualify.

Why can information of such different kinds have the same effect?
Both arguments look for a closed part of the parameter space on
which every open patch has to deal with many rows. In the first
argument we need to find this closed part. In the second, finding
one leads to a contradiction.

There is a different route via a countable $cs^*$-network, which tests
convergent sequences. It gives both dichotomies and a uniform choice of
thinning. On the thinned rows, whenever one point per row works
on a given domain, the union of those entire rows works too.

### Two opposite examples

On a tree of finite words the immediate successors of each word
form a row. Each thinning leaves a branch, which is enough for the
partial promise. The topology makes the branch converge, yet no
converging set can keep infinitely many points in each of infinitely
many rows. Here the converging sets are a countable union of closed
families, so the full dichotomy holds.

In the reverse direction the rows are levels of a tree with an
extra integer coordinate. We can choose those integers to avoid all
the obstructions to convergence. Keeping tails of infinitely many
levels would instead give a single eventual bound for a deliberately
unbounded family. This example has the partial dichotomy and fails
the full one. It also occurs inside a compact Hausdorff space of
the smallest possible cardinality for this failure, the bounding
number $\mathfrak b$.
