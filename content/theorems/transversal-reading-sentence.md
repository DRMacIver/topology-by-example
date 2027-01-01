---
name: 'A first-order sentence for the reading hypothesis'
kind: general
status: lean
lean: TopologyByExample.Forcing.OldReals.ReadableIn.hasSentence
---
## Statement

There is a single closed sentence of set theory which, in each
transitive model $V$ of ZFC, says the following.

There is a $D\in V$ with $D\subseteq\mathcal P(\omega)^V$ such
that

* $D$ has [arithmetic closure](transversal-directed-events.md),
* every function $\omega\to\omega$ in $V$ is eventually dominated
  by such a function in $V$ coded in $D$, and
* $D$ [reads $\mathcal P(\omega)^V$](transversal-reading-codes.md).

Here members of $\mathcal P(\omega)^V$ are identified with the
ordinary sets of natural numbers they represent.

## Proof

The [sentence for localisation and domination](transversal-directed-model.md)
already gives formulas for arithmetic closure, coding a function
by its graph and eventual domination. In particular the single
quantifier over programs there handles preimages under all
primitive recursive functions. The formulas use finite computations
on natural numbers, which have the same meaning in every transitive
model of ZFC.

For reading, put $E=\mathcal P(\omega)^V$. Use the
[description by number codes](transversal-reading-codes.md),
available since arithmetic closure is required. Quantify over
$X\in E$ and require a $Z\in E$ satisfying the two conditions
there.

* For each $A\in D$, the test $S_A$ has finite weight if and
  only if there is an integer $b$ such that for all $k$
  $$
   \sum_{\substack{|s|\le k\\ c(s)\in A}} 2^{k-|s|}\le b2^k .
  $$
  Indeed, dividing by $2^k$ gives the partial sums for the
  weight, increasing to its value. This is an arithmetic
  condition, since at each $k$ only finitely many words need
  to be checked. If it holds, require that eventually the
  prefixes of the characteristic function of $Z$ have codes
  outside $A$.
* Require one $B\in D$ giving the reading. For every $i$ the
  words $s$ with $\langle i,c(s)\rangle\in B$ must all have
  a common length. Require $i\in X$ just when some such word
  consists of the corresponding initial digits of $Z$ at even
  positions. These conditions use number quantifiers and
  membership in $B,X,Z$.

All the arithmetic tests have set-theoretic formulas over $\omega$.
They agree with their external interpretations, since the finite
words and computations are absolute. Quantifying over $D$ and
using the internal power set of $\omega$ for $E$ now gives
the required sentence. $\blacksquare$

## In the universe and in extensions

In the ambient universe this sentence expresses exactly the
[reading hypothesis](transversal-reading-codes.md), since all
subsets of $\omega$ and all function graphs are available.

Let $V\subseteq W$ be transitive models of ZFC. If the functions
$\omega\to\omega$ in $V$ dominate those in $W$ and
$\mathcal P(\omega)^V$ reads $\mathcal P(\omega)^W$, then the
sentence holds in $W$. Indeed, $D=\mathcal P(\omega)^V$ belongs
to $W$. It is arithmetically closed by separation in $V$, and
each function in $V$ has its graph code in $D$ by the same
argument. $\blacksquare$
