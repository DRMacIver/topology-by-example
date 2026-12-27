---
name: 'How many columns determine a continuous map?'
order: 9
status: lean
lean: TopologyByExample.Leptin.columns
---
## Statement

Suppose that $X\times Y$ is Lindelöf. Let $Z$ be Urysohn of
weight at most $\kappa$ for an infinite cardinal $\kappa$.
For every continuous $f:X\times Y\to Z$ there is a set $A$ of
at most $\kappa$ columns such that
$$
x_j\cap A=y_j\cap A\quad(j\in J)
\quad\Longrightarrow\quad f(m,x)=f(m,y)\quad(m\in X).
$$

## Proof

For any open cover of the product choose a countable refining cover
by rectangles with [basic sets](../index.md) in the second factor.
The countably many columns used suffice to keep two arrays with
matching entries in the same rectangle, with $m$ fixed.

Take a base of $Z$ of size at most $\kappa$. For each pair of base
members with disjoint closures, take the cover by the preimages of the
complements of their closures. Collect the columns chosen for all
these covers. There are at most $\kappa$ columns in total. If two
arrays agreeing there had distinct values for fixed $m$, a pair of
the indicated kind would separate them by the Urysohn property.
No member of the corresponding cover could contain both points. $\blacksquare$
