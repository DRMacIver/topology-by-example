---
name: Metacompact refinements by maximal codense ideals
parameters: a second countable connected completely regular T₁ space $X$ with more than one point whose connected subsets are all nowhere dense or dense
conditions:
  - {id: pseudocompact, statement: '$X$ is pseudocompact', lean: 'TopologyByExample.PseudocompactSpace X'}
  - {id: not-pseudocompact, statement: '$X$ is not pseudocompact', lean: '¬TopologyByExample.PseudocompactSpace X'}
  - {id: not-separated, statement: '$X\setminus D$ is connected for every countable $D\subseteq X$', lean: '(∀ D : Set X, D.Countable → IsPreconnected Dᶜ)'}
  - {id: dispersion-set, statement: '$X$ has a countable dispersion set', lean: '(TopologyByExample.HasCountableDispersionSet X)'}
lean:
  binders: "(X : Type) [TopologicalSpace X] [T35Space X] [ConnectedSpace X] [Nontrivial X] [SecondCountableTopology X] [TopologyByExample.ConnectedDichotomySpace X]"
  space: "TopologyByExample.MetacompactRefinement X"
  module: TopologyByExample.Operators.WidelyConnectedRefinements
forms:
  subject: a metacompact refinement by a maximal codense ideal
---
## Definition

Let $X$ be a second countable connected completely regular T₁ space with more than one point. Suppose that every connected subset of $X$ is nowhere dense or dense. We use the following two facts.

1. *Every nonempty open subset $U$ of $X$ has cardinality $\mathfrak c$, and $|X|=\mathfrak c$.* A second countable T₁ space has at most $\mathfrak c$ points. If $U=X$, let $f\colon X\to[0,1]$ be a continuous function that takes the values $0$ and $1$. If $U\ne X$, let $x\in U$ and let $f\colon X\to[0,1]$ be a continuous function with $f(x)=1$ that is $0$ on $X\setminus U$. As $X$ is connected, $f$ is surjective. So $f$ takes all values in $(0,1]$ on $U$.
2. *There is a function $f$ from $X$ to the set of all finite subsets of $X$ such that $\{y\in X:f(y)=S\}$ is dense in $X$ for every finite $S\subseteq X$.* Let $\mathcal B$ be a countable base of nonempty open sets. There are at most $\mathfrak c$ pairs $(U,S)$ with $U\in\mathcal B$ and $S\subseteq X$ finite. By (1) and transfinite recursion we can choose different points $y_{U,S}\in U$ for all these pairs. Let $f(y_{U,S})=S$, and let $f(y)=\emptyset$ for all other $y$.

Fix such a function $f$ and let $A_x=\{y\in X:x\notin f(y)\}$ for $x\in X$. If $S\subseteq X$ is finite, then $\bigcup_{x\in S}A_x$ is disjoint from the dense set $\{y:f(y)=S\}$. So the subsets of these unions form a codense ideal. It is [contained in a maximal codense ideal](../../theorems/maximal-codense-ideals.md) $\mathcal M$. The space is the [refinement of $X$ by $\mathcal M$](../../glossary/maximal-codense-ideal.md). So it has the underlying set $X$, and a set $W$ is open if for every $x\in W$ there are an open subset $U$ of $X$ with $x\in U$ and a set $E\in\mathcal M$ such that $U\setminus E\subseteq W$. We denote it by $X_{\mathcal M}$.

## Description

(∗) *Every countable subset $C$ of $X$ is a member of $\mathcal M$.* The set $\bigcup_{y\in C}f(y)$ is countable and $X$ is uncountable. So there is a point $x\in X$ with $x\notin f(y)$ for all $y\in C$, and $C\subseteq A_x$. By the [basic properties](../../glossary/maximal-codense-ideal.md) of refinements, all countable sets are closed and discrete in $X_{\mathcal M}$.

The refinement is [biconnected](values/biconnected.md) and has [no dispersion point](values/has-dispersion-point.md). It is [functionally Hausdorff](values/functionally-hausdorff.md), [metacompact](values/metacompact.md) and [anticompact](values/anticompact.md), and it satisfies the [countable chain condition](values/countable-chain-condition.md). It is [not countably tight](values/countable-tightness.md), [not Lindelöf](values/lindelof.md) and [meagre in itself](values/second-category.md). If no countable set separates $X$, then the refinement has [no countable dispersion set](values/no-countable-dispersion-set.md).
