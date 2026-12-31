---
name: 'Compact enlargements in radial $\alpha_4$ spaces under PFA'
kind: general
concerns:
  properties: [radial, alpha-4, k-menger]
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.compactEnlargement
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Let $X$ be a [radial](../properties/radial.md)
[$\alpha_4$](../properties/alpha-4.md) space with the
[$k$-Menger property](../properties/k-menger.md).
Each compact set $K\subseteq X$ has a compact superset $L$ with
the following properties.

* For each countable $D\subseteq X$ some neighbourhood $V$ of $K$
  satisfies $D\cap V\subseteq L$.
* Every $G_\delta$ set containing $L$ is a neighbourhood of $K$.

## Proof

**One countable set at a time.**
First fix a countable $D$. Suppose no compact set contains $D\cap V$
for any neighbourhood $V$ of $K$. Extend $D$, the neighbourhoods of
$K$ and the complements of all compact sets to an ultrafilter $q$.
These sets have the finite intersection property since finite unions
of compact sets are compact.

By [bisequentiality of compact traces](bisequential-trace.md)
there are decreasing $S_n\in q$ contained in $D$ such that each
compact set misses some $S_n$. Every neighbourhood of $K$ meets
each $S_n$, so the closed sets $\overline{S_n}$ all meet $K$.
Compactness gives a common point $x$ in $K$.

The countable subspace $D\cup\{x\}$ inherits radiality and $\alpha_4$.
It is Fréchet–Urysohn, since a converging well-ordered subset is
countable here and admits a cofinal sequence. Thus it is
[strongly Fréchet–Urysohn](frechet-urysohn-alpha-4-implies-strongly-frechet-urysohn.md).
Choose $x_n\in S_n$ converging to $x$. The compact set consisting of
$x$ and these terms meets every $S_n$, a contradiction.

**A single compact bound.**
Let $\mathcal F$ consist of the sets $E$ such that for each countable
$D$ there is a neighbourhood $V$ of $K$ with $D\cap V\subseteq E$.
This family is upward closed and closed under finite intersections.
If it contains no compact set, extend it together with the complements
of all compact sets to an ultrafilter $q$.

For every $A\in q$ we have $X\setminus A\notin\mathcal F$.
Hence some countable subset of $A$ meets every neighbourhood of $K$.
Enlarge this subset to a countable $S_A\subseteq A$ lying in no
compact set. To see that this is possible, the open sets omitting a
point of $A$ form a $k$-cover. Indeed, the intersection of all open
supersets of a compact set is compact, so cannot contain $A$.
Take a [countable $k$-subcover](k-menger-implies-k-lindelof.md)
and adjoin one omitted point from each member.

These samples satisfy the [open cover test](bisequential-open-tests.md).
They also satisfy the compact set test. Given countably many samples,
take their union as $D$ in the first part. Some compact set contains
$D\cap V$ for a neighbourhood $V$ of $K$, so it meets every one of
these samples. This contradicts the
[incompatibility of the tests](bisequential-compact-tests.md).
Thus $\mathcal F$ contains a compact set, to which we may adjoin $K$
to obtain $L$.

**Countable intersections.**
Write $G=\bigcap_n U_n$ for open $U_n$ containing $L$. If $G$ is
not a neighbourhood of $K$, some $x\in K$ lies in the closure of
$X\setminus G$. By radiality a well-ordered subset of this complement
converges to $x$. For each $n$ choose a term from which on all terms
lie in $U_n$. These chosen indices are cofinal, since a common upper
bound would give a term in $G$. A cofinal sequence therefore gives a
countable subset of $X\setminus G$ meeting every neighbourhood of $K$,
contrary to the defining property of $L$. $\blacksquare$
