The easiest points to add to a space are isolated ones. How badly
can a space with only one other point behave?

Consider the following question of Arhangel’skii, Problem 10.4(b)
in *Recent Progress in General Topology II* (TBE-OP-1994). Suppose
that whenever a point lies in the closure of a set, some countable
subset already has that point in its closure. Can we embed our
space, assumed Tychonoff, in a Hausdorff topological group with the
same property?

## Two ways to approach a point

The example constructed under Evgenii Pavlov’s direction has
two copies of the same discrete set of labels. Call their points
$x_d$ and $y_d$. They share a single limit point $p$. Near $p$
the two copies behave quite differently. There is a pair inside
every neighbourhood of $p$. Choose any countable list of pairs,
though, and the list splits in two.

* In one part the left points stay away from $p$ while the right
  points converge to it.
* In the other part the right points stay away while the left
  points converge.

Here we list distinct labels and convergence means that only
finitely many exceptions are allowed in any neighbourhood. The
space is normal and Fréchet–Urysohn. Every separable subspace is
even metrizable. In the square the pairs have $(p,p)$ in their
closure, and no countable selection of them does.

## What survives multiplication?

An embedding into a group gives us a way to turn this failure in
the square into a failure inside the group itself. Write
$w_d=x_d^{-1}y_d$, identifying the points with their images.
The identity belongs to the closure of all these differences.
Suppose that it belongs to the closure of a countable subfamily.
Pick one label for each difference and split the resulting list.
One of the two parts must still work.

If $x_d$ is close to $p$ and $w_d$ is close to the identity,
then $y_d=x_dw_d$ is close to $p$. If it is $y_d$ that approaches
$p$, use $x_d=y_dw_d^{-1}$ instead. Either way we can exclude all
but finitely many differences in that part. The exceptional ones
can be excluded individually, even when the ambient group has no
separation axiom. The paper explains why.

This answers Arhangel’skii’s question negatively. It also gives
a normal example for the Fréchet–Urysohn and sequential variants
of Hrušák and Shibakov’s Question 20(b) in *Convergent sequences
in groups and ideals* (TBE-OP-11158 and TBE-OP-11159).
Their Example 39 already gives a nonnormal Fréchet–Urysohn space
outside all Hausdorff sequential groups. They also report a
first-countable example under an additional axiom.

Can one obtain a normal first-countable example in ZFC? This is
the normal variant of their Question 20(c) (TBE-OP-11241). A
countable neighbourhood base at $p$ would already prevent the
failure in the square.
