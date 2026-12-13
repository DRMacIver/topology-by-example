/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.NoetherianCountability
public import TopologyByExample.OpenProblems.FrontierMined.Domains
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# TBE-OP-5147: every Noetherian first-countable $d$-space is countable

We prove `disproved :`
`¬NonHausdorffDomainTheoryRowMUA4x030DSpaceAndNoetherianAndNotCountableAndFH1AA3FF`
by showing `countable_of_noetherian_of_dSpace_of_firstCountable`: every Noetherian first-countable
$d$-space is countable.

Suppose for contradiction that $X$ is an uncountable Noetherian first-countable $d$-space.
1. Since $X$ is Noetherian, the closed subsets of $X$ satisfy the descending chain condition, so
   there is a minimal uncountable closed subset $F \subseteq X$.
2. For any countable subset $C \subseteq F$, each $x \in C$ has a countable open neighbourhood
   basis `(U_{x,n})` ($n \in \mathbb{N}$). Each $F \setminus U_{x,n}$ is a proper closed subset of
   $F$, hence countable by minimality of $F$. Thus
   $C \cup \bigcup_{x \in C, n} (F \setminus U_{x,n})$ is countable, so there exists $y \in F$
   strictly above every $x \in C$ in the specialisation order.
3. By well-founded recursion along `OmegaOne`, we obtain a strictly increasing $\omega_1$-chain
   $f : \omega_1 \to F$ under the specialisation order.
4. Its range $D$ is nonempty and directed, so since $X$ is a $d$-space, $D$ has a specialisation
   least upper bound $s \in \overline{D}$.
5. By first countability at $s$, take a countable open neighbourhood basis `(V_n)`
   ($n \in \mathbb{N}$) of $s$. Each $V_n$ meets $D$ at some $f(\alpha_n)$. Since `OmegaOne`
   has uncountable cofinality, pick $\alpha$ bounding all $\alpha_n$ above, and pick
   $\gamma > \alpha$. Then $f(\alpha) \in V_n$ for every $n$, whence `SpecLE s (f α)`,
   contradicting `SpecLE (f α) (f γ)` with `f α ≠ f γ` and `SpecLE (f γ) s`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5147

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5147: no uncountable Noetherian first-countable $T_0$ $d$-space exists. -/
public theorem disproved :
    ¬NonHausdorffDomainTheoryRowMUA4x030DSpaceAndNoetherianAndNotCountableAndFH1AA3FF :=
  fun ⟨_, _, hunc, _, _, _, _⟩ ↦ hunc countable_of_noetherian_of_dSpace_of_firstCountable

end TopologyByExample.OpenProblems.Solutions.TbeOp5147
