---
name: Adjoining cluster points through a transfinite sequence of extensions
kind: general
status: lean
lean: TopologyByExample.Nyikos.Iteration.complete
concerns:
  properties: [first-countable, countably-compact]
---
## Statement

Let $P$ be a nonempty [first countable](../properties/first-countable.md)
space and $M$ a set. Consider a class of pairs $(Y,D)$ with $Y\subseteq P$
and $D\subseteq M$, ordered by inclusion in both coordinates. Suppose the
class satisfies all four conditions below.

1. It is closed under coordinatewise unions of nonempty chains.
2. Whenever $|D|\le\mathfrak c$, also $|Y|\le\mathfrak c$.
3. For every pair $(Y,D)$ with $|D|<\mathfrak c$ and every sequence in
   $Y$ with no cluster point in $Y$, there is a larger pair $(Y',D')$
   such that $D'\setminus D$ is countable and the sequence has a cluster
   point in $Y'$.
4. Some pair has $|D|<\mathfrak c$.

Then there is a pair $(Z,E)$ in the class with $Z$
[countably compact](../properties/countably-compact.md).

## Proof

We construct a chain in which every sequence that appears eventually
acquires a cluster point. Regard $\mathfrak c$ as its initial ordinal.

*Assigning the sequences.* Every set of size at most $\mathfrak c$ has
at most $\mathfrak c^{\aleph_0}=\mathfrak c$ sequences. For each such
set assign its sequences distinct indices below $\mathfrak c$. Some
indices may be unused. Choose a bijection from $\mathfrak c$ to
$\mathfrak c^3$. For each pair $(\beta,\gamma)$, the ordinals whose
images begin with $(\beta,\gamma)$ form a set of size $\mathfrak c$.
They are therefore unbounded in $\mathfrak c$.

*Building the chain.* Start with a pair $(Y_0,D_0)$ given by condition
$4$. Take unions at nonzero limits. At step $\alpha$, read the first
two coordinates $(\beta,\gamma)$ of the image of $\alpha$. If
$\beta\le\alpha$ and $\gamma$ indexes a sequence of $Y_\beta$, apply
condition $3$ to $(Y_\alpha,D_\alpha)$ and this sequence, provided it
has no cluster point there. Use the resulting pair at $\alpha+1$.
In every other case repeat the current pair.

The second coordinate at $\alpha<\mathfrak c$ has size at most
$\max\{|D_0|,\aleph_0,|\alpha|\}$, since each step adds at most
countably many elements. This is strictly below $\mathfrak c$, so both
the indexing and the application of condition $3$ are available.

*Countable compactness of the union.* The
[cofinality](../glossary/ordinal-and-cofinality.md) of $\mathfrak c$
is uncountable. Otherwise $\mathcal P(\mathbb N)$ would be a countable
union of families $\mathcal A_n$ of size less than $\mathfrak c$.
Partition $\mathbb N$ into infinite sets $I_n$. On each $I_n$ choose
a subset different from every $A\cap I_n$ for $A\in\mathcal A_n$.
The union of the chosen subsets belongs to none of the families.

Take $(Z,E)$ to be the union of the chain. Every sequence in $Z$
already lies in some $Y_\beta$, by uncountable cofinality. Its index
there is considered at a step after $\beta$. A cluster point obtained
by that step remains a cluster point in $Z$, since all topologies are
induced from $P$. The [sequence criterion for countable compactness](../properties/countably-compact.md)
now applies. $\blacksquare$
