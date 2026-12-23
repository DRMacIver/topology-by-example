---
name: Trees with refined ends
aliases: []
parameters: 'a space $Y$ and a map $i:Y\to\{0,1\}^{\mathbb N}$'
conditions:
  - {id: ends, statement: '$i$ is continuous and injective and its image is closed', lean: 'TopologyByExample.EndTree.IsEnds i'}
  - {id: not-compact, statement: '$Y$ is not compact', lean: '¬CompactSpace Y'}
  - {id: first-countable, statement: '$Y$ is first countable', lean: 'FirstCountableTopology Y'}
  - {id: not-first-countable, statement: '$Y$ is not first countable', lean: '¬FirstCountableTopology Y'}
  - {id: second-countable, statement: '$Y$ is second countable and not empty', lean: 'Nonempty Y ∧ SecondCountableTopology Y'}
  - {id: not-second-countable, statement: '$Y$ is not second countable', lean: '¬SecondCountableTopology Y'}
  - {id: frechet-urysohn, statement: '$Y$ is Fréchet–Urysohn', lean: 'FrechetUrysohnSpace Y'}
  - {id: countably-tight, statement: '$Y$ is countably tight', lean: 'TopologyByExample.CountablyTightSpace Y'}
  - {id: not-sequential, statement: '$Y$ is not sequential', lean: '¬SequentialSpace Y'}
  - {id: sigma-compact, statement: '$Y$ is $\sigma$-compact', lean: 'SigmaCompactSpace Y'}
  - {id: not-sigma-compact, statement: '$Y$ is not $\sigma$-compact', lean: '¬SigmaCompactSpace Y'}
  - {id: lindelof, statement: '$Y$ is Lindelöf', lean: 'LindelofSpace Y'}
  - {id: not-lindelof, statement: '$Y$ is not Lindelöf', lean: '¬LindelofSpace Y'}
  - {id: perfect, statement: 'every closed subset of $Y$ is a countable intersection of open sets', lean: '∀ A : Set Y, IsClosed A → IsGδ A'}
  - {id: not-countably-metacompact, statement: '$Y$ is not countably metacompact', lean: '¬TopologyByExample.CountablyMetacompactSpace Y'}
lean:
  binders: "(Y : Type) [TopologicalSpace Y] (i : Y → TopologyByExample.EndTree.Cantor)"
  space: "TopologyByExample.EndTree.Space i"
  module: TopologyByExample.Spaces.EndTreeValues
forms:
  subject: a tree with refined ends
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set, and let $t_n=1-2^{-n}$ for $n\in\mathbb N$. We first describe the compact space of all branches of the infinite binary tree. For $x\in C$ and $t\in[0,1]$ let
$$[x,t]=\big(t,(x_n\max(0,t-t_n))_{n\in\mathbb N}\big)\in[0,1]\times[0,1]^{\mathbb N}.$$
Let $K$ be the set of all points $[x,t]$, with the subspace topology. The number $t$ is the *height* of $[x,t]$. We have $[x,t]=[y,s]$ if and only if $t=s$ and $x_n=y_n$ for all $n$ with $t_n<t$. So the branches $\{[x,t]:t\in[0,1]\}$ and $\{[y,t]:t\in[0,1]\}$ agree up to the height $t_n$ for the first index $n$ with $x_n\ne y_n$. The points $[x,1]$ are the *ends*.

Let $Y$ be a space and let $i:Y\to C$ be a continuous injective map with closed image. The **tree with refined ends** given by $i$ is the set $K$ with the topology that arises from the topology of $K$ by [refining the topology along a closed subset](../../glossary/refinement-along-closed-subset.md) for the map
$$j:Y\to K,\qquad j(y)=[i(y),1].$$

## Description

The map $(x,t)\mapsto[x,t]$ from $C\times[0,1]$ onto $K$ is continuous. So $K$ is a compact metrizable space, and the map is a quotient map. The map $x\mapsto[x,1]$ is an embedding of $C$ with closed image. So the image $E$ of $j$ is closed in $K$, and the other assumptions for the refined topology hold as well: $j$ is continuous and injective, and $K\setminus E$ is dense, since $[x,1]$ is the limit of $[x,t]$ for $t\to1$.

*Blocks.* Let $x\in C$ and $k\in\mathbb N$, and let $a<b$ be real numbers with $t_n\le a$ for all $n<k$ and $a<t_k$. The set $B$ of all $[z,s]$ with $a<s<b$ such that $z_n=x_n$ for all $n<k$ is a *block*. It is open in $K$: if $[z,s]=[z',s']$ and $s>a$, then $z$ and $z'$ agree at all $n<k$, so the preimage of $B$ in $C\times[0,1]$ is given by the same open conditions on $z$ and $s$. All branches that meet $B$ contain the points $[x,u]$ with $a<u\le t_k$.

*Every open set $V\subseteq K$ with $[x,t]\in V$ contains a block $B$ as above with $a<t<b$.* First let $t<1$, and let $k$ be the least index with $t\le t_k$. For all $z\in C$ that agree with $x$ at all $n<k$ we have $[z,t]=[x,t]\in V$. The set of these $z$ is compact. So there are $a<t<b$ such that $[z,s]\in V$ for all these $z$ and all $s\in[0,1]$ with $a<s<b$, and we may choose $a$ so large that $t_n\le a$ for all $n<k$. Now let $t=1$. There are $m\in\mathbb N$ and $c<1$ such that $[z,s]\in V$ for all $s>c$ and all $z$ that agree with $x$ at all $n<m$. We choose $l\ge m$ with $t_l>c$, and let $k=l+1$, $a=t_l$ and $b=2$.

*Branches.* For every $x\in C$ the map $t\mapsto[x,t]$ from $[0,1]$ to $K$ with the refined topology is continuous. This is clear at all $t<1$. A neighbourhood of $[x,1]$ in the refined topology contains $V\setminus E$ for some neighbourhood $V$ of $[x,1]$ in $K$, and so it contains $[x,t]$ for all $t<1$ close to $1$.

The spaces of the family are [functionally Hausdorff](values/functionally-hausdorff.md), [path connected](values/path-connected.md) and [locally path connected](values/locally-path-connected.md). They are [pseudocompact](values/pseudocompact.md), but they are [not semiregular](values/semiregular.md) if $Y$ is not compact. They have a [countable subset with totally disconnected complement](values/has-countable-dispersion-set.md). The space $Y$ is homeomorphic to the closed subspace $E$. If $Y$ is [first countable](values/first-countable.md), [Fréchet–Urysohn](values/frechet-urysohn.md), [countably tight](values/countable-tightness.md), [Lindelöf](values/lindelof.md) or [$\sigma$-compact](values/sigma-compact.md), then so is the whole space.
