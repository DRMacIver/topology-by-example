---
name: A Lindelöf P-space factor preserves selection for finite and compact sets
kind: transfer
operator: product
clauses:
  - [~arg1.omega-menger, ~arg2.lindelof, ~arg2.p-space, result.omega-menger]
  - [~arg1.lindelof, ~arg1.p-space, ~arg2.omega-menger, result.omega-menger]
  - [~arg1.omega-rothberger, ~arg2.lindelof, ~arg2.p-space, result.omega-rothberger]
  - [~arg1.lindelof, ~arg1.p-space, ~arg2.omega-rothberger, result.omega-rothberger]
  - [~arg1.omega-lindelof, ~arg2.lindelof, ~arg2.p-space, result.omega-lindelof]
  - [~arg1.lindelof, ~arg1.p-space, ~arg2.omega-lindelof, result.omega-lindelof]
  - [~arg1.k-menger, ~arg2.lindelof, ~arg2.p-space, result.k-menger]
  - [~arg1.lindelof, ~arg1.p-space, ~arg2.k-menger, result.k-menger]
  - [~arg1.k-rothberger, ~arg2.lindelof, ~arg2.p-space, result.k-rothberger]
  - [~arg1.lindelof, ~arg1.p-space, ~arg2.k-rothberger, result.k-rothberger]
  - [~arg1.k-lindelof, ~arg2.lindelof, ~arg2.p-space, result.k-lindelof]
  - [~arg1.lindelof, ~arg1.p-space, ~arg2.k-lindelof, result.k-lindelof]
status: lean
lean: TopologyByExample.PSpace.wins_prod
lean_proof: >-
  ⟨fun h hl hp ↦ @TopologyByExample.PSpace.wins_prod X Y _ _ TopologyByExample.CoverGames.Kind.omega TopologyByExample.CoverGames.Size.fin hp hl (by simp) h,
  fun hl hp h ↦ @TopologyByExample.PSpace.prod_wins Y X _ _ TopologyByExample.CoverGames.Kind.omega TopologyByExample.CoverGames.Size.fin hp hl (by simp) h,
  fun h hl hp ↦ @TopologyByExample.PSpace.wins_prod X Y _ _ TopologyByExample.CoverGames.Kind.omega TopologyByExample.CoverGames.Size.one hp hl (by simp) h,
  fun hl hp h ↦ @TopologyByExample.PSpace.prod_wins Y X _ _ TopologyByExample.CoverGames.Kind.omega TopologyByExample.CoverGames.Size.one hp hl (by simp) h,
  fun h hl hp ↦ @TopologyByExample.PSpace.countableSubcover_prod X Y _ _ TopologyByExample.CoverGames.Kind.omega hp hl (by simp) h,
  fun hl hp h ↦ @TopologyByExample.PSpace.prod_countableSubcover Y X _ _ TopologyByExample.CoverGames.Kind.omega hp hl (by simp) h,
  fun h hl hp ↦ @TopologyByExample.PSpace.wins_prod X Y _ _ TopologyByExample.CoverGames.Kind.compact TopologyByExample.CoverGames.Size.fin hp hl (by simp) h,
  fun hl hp h ↦ @TopologyByExample.PSpace.prod_wins Y X _ _ TopologyByExample.CoverGames.Kind.compact TopologyByExample.CoverGames.Size.fin hp hl (by simp) h,
  fun h hl hp ↦ @TopologyByExample.PSpace.wins_prod X Y _ _ TopologyByExample.CoverGames.Kind.compact TopologyByExample.CoverGames.Size.one hp hl (by simp) h,
  fun hl hp h ↦ @TopologyByExample.PSpace.prod_wins Y X _ _ TopologyByExample.CoverGames.Kind.compact TopologyByExample.CoverGames.Size.one hp hl (by simp) h,
  fun h hl hp ↦ @TopologyByExample.PSpace.countableSubcover_prod X Y _ _ TopologyByExample.CoverGames.Kind.compact hp hl (by simp) h,
  fun hl hp h ↦ @TopologyByExample.PSpace.prod_countableSubcover Y X _ _ TopologyByExample.CoverGames.Kind.compact hp hl (by simp) h⟩
---
## Statement

Let $Y$ be a [Lindelöf](../properties/lindelof.md) [P-space](../properties/p-space.md). Then
each of the following properties of $X$ passes to the [product](../operators/product.md) $X\times Y$:
[ω-Menger](../properties/omega-menger.md), [ω-Rothberger](../properties/omega-rothberger.md),
[ω-Lindelöf](../properties/omega-lindelof.md), [$k$-Menger](../properties/k-menger.md),
[$k$-Rothberger](../properties/k-rothberger.md) and [$k$-Lindelöf](../properties/k-lindelof.md).

## Proof

The *targets* in a space are its finite subsets for the properties with $\omega$ and its compact subsets for those with $k$.
All covers below consist of proper open subsets, and each target lies in some member. Continuous images of targets are
targets, and the product of a target in $X$ and a finite subset of $Y$ is a target. We may assume that $X$ and $Y$ are
nonempty.

*Slices.* Let $\mathcal U$ be such a cover of $X\times Y$ and let $T\subseteq Y$ be finite. Let $\mathcal U^T$ be the family of
all open $V\subseteq X$ for which there are an open $W\supseteq T$ and $U\in\mathcal U$ with $V\times W\subseteq U$. If
$K\subseteq X$ is a target, then $K\times T$ lies in some $U\in\mathcal U$. Since $K$ and $T$ are compact, there are open sets
$V\supseteq K$ and $W\supseteq T$ with $V\times W\subseteq U$. So every target in $X$ lies in a member of $\mathcal U^T$.

*Strips.* Let $\mathcal U_0,\mathcal U_1,\dots$ be such covers of $X\times Y$ and let $T\subseteq Y$ be finite. Suppose that $X$ is
ω-Menger or $k$-Menger, for the corresponding targets. We find finite $\mathcal G_n\subseteq\mathcal U_n$ and an open
$W\supseteq T$ such that for every target $K\subseteq X$ the set $K\times W$ lies in a member of some $\mathcal G_n$. If
$X\in\mathcal U_n^T$ for some $n$, one member of $\mathcal U_n$ contains $X\times W$ for an open $W\supseteq T$, and this is
enough. Otherwise the families $\mathcal U_n^T$ are covers of $X$ of the kind considered. Take finite selections
$\mathcal S_n\subseteq\mathcal U_n^T$ such that each target lies in a member of some $\mathcal S_n$. For each $V\in\mathcal S_n$ choose
$W_{n,V}\supseteq T$ and $U_{n,V}\in\mathcal U_n$ with $V\times W_{n,V}\subseteq U_{n,V}$. The sets $U_{n,V}$ form
$\mathcal G_n$, and $W=\bigcap_{n,V}W_{n,V}$ is open because $Y$ is a P-space.

*Capturing the targets in $Y$.* Suppose that for each finite $T\subseteq Y$ an open $W_T\supseteq T$ is given. The space $Y$ is
[ω-Lindelöf](omega-lindelof-finite-powers.md), as its [finite powers are Lindelöf](p-space-lindelof-finite-products.md). So there
are finite sets $T_0,T_1,\dots$ such that every finite subset of $Y$ lies in some $W_{T_j}$ (if some $W_T$ equals $Y$, let
every $T_j$ be this $T$). Every compact $C\subseteq Y$ also
lies in some $W_{T_j}$. Indeed, each $y\in Y$ has the open neighbourhood $B_y=\bigcap\{W_{T_j}:y\in W_{T_j}\}$. Finitely many
sets $B_{y_1},\dots,B_{y_m}$ cover $C$, and if $\{y_1,\dots,y_m\}\subseteq W_{T_j}$, then $C\subseteq W_{T_j}$.

*Selection.* Let $X$ be ω-Menger or $k$-Menger and let covers of $X\times Y$ be given, indexed as $\mathcal U_{j,i}$ with
$i,j\in\mathbb N$. For every finite $T\subseteq Y$ and $j\in\mathbb N$ take a strip $W_{T,j}$ with selections
$\mathcal G^T_{j,i}\subseteq\mathcal U_{j,i}$ for the sequence $(\mathcal U_{j,i})_{i\in\mathbb N}$. Apply the previous step to
$W_T=\bigcap_jW_{T,j}$ and select $\mathcal G^{T_j}_{j,i}$ from $\mathcal U_{j,i}$. Let $A\subseteq X\times Y$ be a target. Its projection
to $Y$ lies in some $W_{T_j}\subseteq W_{T_j,j}$. If $K$ is its projection to $X$, then $K\times W_{T_j,j}$ lies in a member
of some $\mathcal G^{T_j}_{j,i}$, and this member contains $A$.

For the ω-Rothberger and $k$-Rothberger properties the same argument applies with one-element selections. For the
ω-Lindelöf and $k$-Lindelöf properties let $\mathcal U$ be a single cover. For each finite $T$ there are a countable
$\mathcal G^T\subseteq\mathcal U$ and an open $W_T\supseteq T$ such that every set $K\times W_T$, with $K$ a target, lies in a member of
$\mathcal G^T$. The countable family $\bigcup_j\mathcal G^{T_j}$ is as required. $\blacksquare$
