---
name: Local properties of finite support extensions
kind: transfer
operator: finite-support-extension
clauses:
  - [~arg1.t0, result.t0]
  - [~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~result.weakly-locally-compact, arg1.weakly-locally-compact]
  - [~result.semiregular, arg1.discrete]
status: lean
lean: TopologyByExample.FiniteSupportExtension.t0_of_t0
lean_proof: >-
  ⟨fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.t0_of_t0,
  fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.frechetUrysohn_of_frechetUrysohn,
  fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.weaklyLocallyCompact_of_extension,
  fun h ↦ by let := h; exact TopologyByExample.FiniteSupportExtension.discrete_of_semiregular⟩
---
## Statement

The [finite support extension](../operators/finite-support-extension.md)
preserves $T_0$ and the Fréchet–Urysohn property. If the extension is
weakly locally compact, then so is $X$. If the extension is semiregular,
then $X$ is discrete.

## Proof

For finite $A\subseteq X$ the set of all original points together with
the vertices $v_B$ for $B\subseteq A$ is open. These sets distinguish
different vertices. The original copy of $X$ is open, giving the $T_0$
assertion.

Suppose $X$ is Fréchet–Urysohn. At original points we can use sequences
in the open copy of $X$. Suppose $v_A\in\overline S$ and put $T=S\cap X$.
If some $x\in A$ lies in the closure of $T$, a sequence in $T$ tending
to $x$ also tends to $v_A$. Otherwise intersect the open set above
with the open set of points supported in $X\setminus\overline T$, taking
the closure in $X$. This neighbourhood of $v_A$ must meet $S$ at a
vertex $v_B$ with $B\subseteq A$. The constant sequence there suffices.

The union of the supports of a compact set is compact in $X$. Indeed,
given an open cover of that union, the points supported in finite unions
of cover members form an open cover of the compact set. A finite
subcover uses just finitely many of the original cover members. Applied
to a compact neighbourhood of an original point, the union of supports
is a compact neighbourhood in $X$.

Finally suppose the extension is semiregular. Take a regular open
neighbourhood $V$ of $v_{\{x\}}$ contained in the open set above for
$A=\{x\}$. Its trace $U$ on $X$ contains $x$. Since $v_\varnothing\in V$,
every vertex lies in $\overline V$. The open set of points supported
in $U$ is therefore contained in $\operatorname{int}\overline V=V$.
In particular $v_{\{y\}}\in V$ for every $y\in U$, forcing $U=\{x\}$.
$\blacksquare$
