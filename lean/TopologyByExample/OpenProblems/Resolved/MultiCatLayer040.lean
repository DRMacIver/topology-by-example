/-
Copyright (c) 2026 Evgenii Pavlov, Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.Basic.Finite.Defs
public import Mathlib.Order.Directed
public import Mathlib.Order.Interval.Set.Defs
public import Mathlib.SetTheory.ZFC.Basic
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.SetTheory.ZFC.Ordinal
import Mathlib.Topology.Bases
public import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups1Part03
import TopologyByExample.OpenProblems.Resolved.Helpers.FreeBoolean
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer039
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer060
import TopologyByExample.OpenProblems.Resolved.SetTheoreticFlagship

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer040`

DAG-level domain-clustered bundle of 8 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CccDowker.lean
section _Consolidated_001

/-!
# Rudin's problem B2 on the countable chain condition

This is a direct corollary of Deklan Webster's separable Dowker space (TBE-OP-0067).
Pick a point of the countable dense set in each member of a disjoint family of nonempty
open sets. These points are distinct, so the family is countable. We use Lucas Wiman's
formalization of this implication in terms of cellularity.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CccDowker

/-- TBE-OP-0746. There exists a Dowker space of countable cellularity in ZFC. -/
theorem proved : PearlTopologyProceedings2.RudinB2CccDowkerSpaceZfc := by
  obtain ⟨X, t, hX, hsep⟩ := SeparableDowker.proved
  exact ⟨X, t, hX, topCellularity_le_aleph0_of_separableSpace X⟩

end TopologyByExample.OpenProblems.Solutions.CccDowker

end

end _Consolidated_001

-- Source: TbeOp0562/Shells.lean
section _Consolidated_002

/-!
# Splitting the shells in an internal resolution

The obstruction to convergence uses the splitting family inside the model.
An infinite set approaching a point admits a countably infinite subset
distinguished from that point by a common countable stage. The corresponding
shell numbers form an infinite subset of the integers in the model. Splitting
this set would force both colours to occur arbitrarily close to the point.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open TopologyByExample.Forcing TransitiveModel PerfectNormal

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T A p 𝒮 : ZFSet.{0}}

private theorem omega_injection (ha : A ∈ M) (hp : p ∈ M)
    (hi : ¬ ∃ n ∈ ZFSet.omega, HasInjectionIn M A n) :
    HasInjectionIn M ZFSet.omega (A \ {p}) := by
  have hd := sdiff_mem ha (singleton_mem hp)
  obtain ⟨θ, hθ, hθo, f, hf, hinj, hsur⟩ := exists_hasBijectionIn_ordinal hd
  have hsub : ZFSet.omega ⊆ θ := by
    rcases isOrdinal_omega.mem_trichotomous hθo with h | h | h
    · exact hθo.isTransitive _ h
    · exact h ▸ fun _ hi ↦ hi
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp h
      have hfin : IsFiniteIn M (A \ {p}) := ⟨n, f, hf, hinj, hsur⟩
      apply (hi ((isFiniteIn_iff_exists_hasInjectionIn_omega ha).mp ?_)).elim
      refine isFiniteIn_of_subset ha (insert_mem hp hd) ?_ (isFiniteIn_insert hp hd hfin)
      intro x hx
      by_cases hxp : x = p
      · exact ZFSet.mem_insert_iff.mpr (Or.inl hxp)
      · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_sdiff.mpr ⟨hx, mt ZFSet.mem_singleton.mp hxp⟩)
  exact hasInjectionIn_trans omega_mem hθ hd (hasInjectionIn_of_subset omega_mem hsub)
    ⟨f, hf, hinj⟩

private theorem range_countable {f : ZFSet.{0}} (hf : f ∈ M)
    (h : ZFSet.IsFunc ZFSet.omega X f) : IsCountableIn M (ran f) := by
  have hdom := dom_eq_of_isFunc h
  refine isCountableIn_of_hasSurjectionIn (ran_mem hf) omega_mem
    ⟨f, hf, hdom ▸ (isFunction_of_isFunc h).isFunc_dom_ran, ?_⟩ isCountableIn_omega
  intro y hy
  obtain ⟨x, hxy⟩ := mem_ran.mp hy
  exact ⟨x, (ZFSet.pair_mem_prod.mp (h.1 hxy)).1, hxy⟩

private theorem differs_at {x y κ : ZFSet.{0}} (hx : x ⊆ κ) (hy : y ⊆ κ) (hne : x ≠ y) :
    ∃ i ∈ κ, ¬ (i ∈ x ↔ i ∈ y) := by
  by_contra! h
  exact hne (ZFSet.ext fun i ↦ ⟨fun hi ↦ (h i (hx hi)).mp hi, fun hi ↦ (h i (hy hi)).mpr hi⟩)

private theorem differs_before {x y i α : ZFSet.{0}} (hi : i ∈ α) (h : ¬ (i ∈ x ↔ i ∈ y)) :
    x ∩ α ≠ y ∩ α := by
  intro he
  apply h
  have hxy : i ∈ x ∩ α ↔ i ∈ y ∩ α := he ▸ Iff.rfl
  simpa only [ZFSet.mem_inter, hi, and_true] using hxy

/-- A countable set away from a point is already separated from it by the
projections to a single countable stage. -/
private theorem common_stage (ha : A ∈ M) (haX : A ⊆ powersetIn M (aleph1In M))
    (hi : ¬ ∃ n ∈ ZFSet.omega, HasInjectionIn M A n)
    (hp : p ∈ powersetIn M (aleph1In M)) :
    ∃ B ∈ M, B ⊆ A ∧ B.toSet.Infinite ∧ ∃ α ∈ aleph1In M, ∀ x ∈ B, x ∩ α ≠ p ∩ α := by
  have hw := aleph1In_mem (M := M)
  obtain ⟨hpM, hps⟩ := (mem_powersetIn hw).mp hp
  obtain ⟨f, hf, hinj⟩ := omega_injection ha hpM hi
  let Step := fun n (_ : ZFSet.{0}) i ↦ ∃ x ∈ A, ZFSet.pair n x ∈ f ∧ ¬ (i ∈ x ↔ i ∈ p)
  have hd : Definable3 M Step :=
    (Delta0Pred.bex_const trans ha ((Delta0Pred.pair_mem_const trans nonempty hf 1 0).and
      ((Delta0Pred.mem nonempty 3 0).iff (Delta0Pred.mem_const hpM 3)).not)).toDefinable
  obtain ⟨g, hg, hstep⟩ := exists_ord_seq_of_step omega_mem isOrdinal_omega hw
    omega_mem_aleph1In hd (fun n hn _ _ _ _ ↦ by
      obtain ⟨x, hnx, _⟩ := hinj.1.2 n hn
      obtain ⟨hx, hne⟩ := ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (hinj.1.1 hnx)).2
      obtain ⟨i, hwi, hdiff⟩ := differs_at ((mem_powersetIn hw).mp (haX hx)).2 hps
        (mt ZFSet.mem_singleton.mpr hne)
      exact ⟨i, hwi, x, hx, hnx, hdiff⟩)
  obtain ⟨hgM, hgf⟩ := (TransitiveModel.mem_funsIn omega_mem hw).mp hg
  have hs : ran g ⊆ aleph1In M := by
    intro i hi
    obtain ⟨n, hn⟩ := mem_ran.mp hi
    exact (ZFSet.pair_mem_prod.mp (hgf.1 hn)).2
  obtain ⟨α, hα, hb⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hgM) hs
    (range_countable hgM hgf)
  refine ⟨ran f, ran_mem hf, ?_, ?_, α, hα, ?_⟩
  · intro x hx
    obtain ⟨n, hn⟩ := mem_ran.mp hx
    exact (ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (hinj.1.1 hn)).2).1
  · have hfinj : Function.Injective (fun n : ℕ ↦ apply f (zfNat n)) :=
      fun n m h ↦ zfNat_injective (hinj.apply_inj (zfNat_mem_omega n) (zfNat_mem_omega m) h)
    refine (Set.infinite_range_of_injective hfinj).mono ?_
    rintro _ ⟨n, rfl⟩
    exact mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hinj.1)
      ((dom_eq_of_isFunc hinj.1).symm ▸ zfNat_mem_omega n)⟩
  · intro x hx
    obtain ⟨n, hnx⟩ := mem_ran.mp hx
    have hn := (ZFSet.pair_mem_prod.mp (hinj.1.1 hnx)).1
    obtain ⟨y, _, hny, hdif⟩ := hstep n hn
    obtain rfl := (isFunction_of_isFunc hinj.1).2 _ _ _ hnx hny
    exact differs_before (hb _ (mem_ran.mpr ⟨n, pair_apply_mem (isFunction_of_isFunc hgf)
      ((dom_eq_of_isFunc hgf).symm ▸ hn)⟩)) hdif

/-- Shells at a point over each stage of the resolution. Off the fibre the
shell number is locally constant. Near the point the numbers grow without
bound, and each splitter eventually decides their colour. -/
def ShellsIn (M : Set ZFSet.{0}) [TransitiveModel M] (T 𝒮 : ZFSet.{0}) : Prop :=
  let X := powersetIn M (aleph1In M)
  ∀ p ∈ X, ∀ α ∈ aleph1In M, ∃ r ∈ M, ZFSet.IsFunc X ZFSet.omega r ∧
    (∀ y ∈ X, y ∩ α ≠ p ∩ α → ∃ V ∈ T, y ∈ V ∧
      ∀ z ∈ V, z ∩ α ≠ p ∩ α ∧ apply r z = apply r y) ∧
    (∀ N ∈ ZFSet.omega, ∃ U ∈ T, p ∈ U ∧
      ∀ x ∈ U, x ∩ α ≠ p ∩ α → N ∈ apply r x) ∧
    ∀ S ∈ 𝒮, ∃ U ∈ T, p ∈ U ∧
      ((∀ x ∈ U, x ∩ α ≠ p ∩ α → apply r x ∈ S) ∨
        ∀ x ∈ U, x ∩ α ≠ p ∩ α → apply r x ∉ S)

/-- Local constancy away from each fibre separates points. -/
theorem ShellsIn.hausdorff (h : ShellsIn M T 𝒮) :
    HausdorffIn (powersetIn M (aleph1In M)) T := by
  intro a ha b hb hne
  obtain ⟨i, hi, hd⟩ := differs_at ((mem_powersetIn aleph1In_mem).mp hb).2
    ((mem_powersetIn aleph1In_mem).mp ha).2 hne.symm
  obtain ⟨r, _, hr, hloc, hlarge, _⟩ := h a ha (insert i i) (isLimitOrdinal_aleph1In.2.2 i hi)
  obtain ⟨V, hv, hbV, hV⟩ := hloc b hb (differs_before (ZFSet.mem_insert _ _) hd)
  obtain ⟨U, hu, haU, hU⟩ := hlarge _ (apply_mem_codomain hr hb)
  refine ⟨U, hu, V, hv, haU, hbV, fun z _ ⟨hzU, hzV⟩ ↦ ?_⟩
  obtain ⟨hdiff, heq⟩ := hV z hzV
  exact ZFSet.mem_irrefl _ (heq ▸ hU z hzU hdiff : apply r b ∈ apply r b)

private theorem infinite_of_unbounded (hi : IsInfiniteSubOmega A) : A.toSet.Infinite := by
  intro hfin
  obtain ⟨m, hm⟩ := (hfin.preimage zfNat_injective.injOn).bddAbove
  obtain ⟨n, hn, hmn⟩ := hi.2 _ (zfNat_mem_omega m)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hi.1 hn)
  exact (zfNat_mem_iff.mp hmn).not_ge (hm (show k ∈ zfNat ⁻¹' A.toSet from hn))

/-- The splitting argument can be carried out using just the sets in the model. -/
theorem ShellsIn.not_converges (h : ShellsIn M T 𝒮)
    (hsplit : ∀ A ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega A →
      ∃ S ∈ 𝒮, IsInfiniteSubOmega (A ∩ S) ∧ IsInfiniteSubOmega (A \ S)) :
    ¬ ConvergesIn M (powersetIn M (aleph1In M)) T := by
  rintro ⟨p, hp, A, ha, has, hi, hconv⟩
  obtain ⟨B, hb, hba, hbi, α, hα, hdiff⟩ := common_stage ha has hi hp
  obtain ⟨r, hr, hrf, _, hlarge, hdecide⟩ := h p hp α hα
  let D := ZFSet.sep (fun n ↦ ∃ x ∈ B, ZFSet.pair x n ∈ r) ZFSet.omega
  have hd : D ∈ M := by
    apply sep_mem_of_definable _ omega_mem
    exact (Delta0Pred.bex_const trans hb
      (Delta0Pred.pair_mem_const trans nonempty hr 0 1)).toDefinable
  have hflarge : IsInfiniteSubOmega D := by
    refine ⟨ZFSet.sep_subset, fun N hN ↦ ?_⟩
    obtain ⟨U, hu, hpu, hU⟩ := hlarge N hN
    obtain ⟨F, hf, _, hfin, huf⟩ := hconv U hu hpu
    have hff := finite_members ((isFiniteIn_iff_exists_hasInjectionIn_omega hf).mpr hfin)
    obtain ⟨x, hx, hnot⟩ := Set.not_subset.mp (fun hsub ↦ hbi (hff.subset hsub))
    have hxB : x ∈ B := hx
    obtain ⟨n, hxn, _⟩ := hrf.2 x (has (hba hxB))
    refine ⟨n, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hrf.1 hxn)).2, x, hxB, hxn⟩, ?_⟩
    rw [← apply_eq_of_mem (isFunction_of_isFunc hrf) hxn]
    exact hU x ((huf x (hba hxB)).resolve_right hnot) (hdiff x hxB)
  obtain ⟨S, hs, hin, hout⟩ := hsplit D ((mem_powersetIn omega_mem).mpr ⟨hd, hflarge.1⟩)
    hflarge
  obtain ⟨U, hu, hpu, hU⟩ := hdecide S hs
  obtain ⟨F, hf, _, hfin, huf⟩ := hconv U hu hpu
  have hff := (finite_members ((isFiniteIn_iff_exists_hasInjectionIn_omega hf).mpr hfin)).image
    (apply r)
  have hboth {C : ZFSet.{0}} (hc : IsInfiniteSubOmega C) (hsub : C ⊆ D) :
      ∃ x ∈ U, x ∩ α ≠ p ∩ α ∧ apply r x ∈ C := by
    obtain ⟨n, hn, hn'⟩ := Set.not_subset.mp (fun hsub' ↦
      infinite_of_unbounded hc (hff.subset hsub'))
    obtain ⟨x, hx, hxn⟩ := (ZFSet.mem_sep.mp (hsub hn)).2
    have he := apply_eq_of_mem (isFunction_of_isFunc hrf) hxn
    exact ⟨x, (huf x (hba hx)).resolve_right fun hxf ↦ hn' ⟨x, hxf, he⟩, hdiff x hx, he ▸ hn⟩
  rcases hU with hU | hU
  · obtain ⟨x, hx, hdiff', hn⟩ := hboth hout fun _ hy ↦ (ZFSet.mem_sdiff.mp hy).1
    exact (ZFSet.mem_sdiff.mp hn).2 (hU x hx hdiff')
  · obtain ⟨x, hx, hdiff', hn⟩ := hboth hin fun _ hy ↦ (ZFSet.mem_inter.mp hy).1
    exact hU x hx hdiff' (ZFSet.mem_inter.mp hn).2

/-- A compact resolution for an internal family of subsets of `ω` of
size at most `ℵ₁`. The topology must be compact, with uncountably many clopen
coordinates, and must realize the shell conditions for that family. -/
def CompactResolutionIn (M : Set ZFSet.{0}) [TransitiveModel M] (𝒮 : ZFSet.{0}) : Prop :=
  let X := powersetIn M (aleph1In M)
  ∃ T ∈ M, IsTopologyIn M X T ∧ CompactIn M X T false ∧ ShellsIn M T 𝒮 ∧
    ∃ I ∈ M, I ⊆ aleph1In M ∧ ¬ IsCountableIn M I ∧ ClopenCoordinates X T I

end TopologyByExample.OpenProblems.Solutions.TbeOp0562

end

end _Consolidated_002

-- Source: TbeOp0852.lean
section _Consolidated_003

/-!
# A Hausdorff countably compact paratopological group that is not a topological group, in ZFC

Problem TBE-OP-0852 (Arhangel'skii–Tkachenko, Open Problem 2.4.1, first part; Guran's question)
asks for a ZFC example of a Hausdorff countably compact paratopological group that is not a
topological group.

The group is the free abelian group `G` on the initial ordinal of `𝔠` with the Hausdorff countably
compact group topology `τ` of Fraga and Rodrigues (arXiv:2608.17317, preprint). Every injective
sequence in `G` has a subsequence converging along a free ultrafilter, in `τ`, to a basis vector
`e_i` with `i` above all coordinates of the sequence; this gives the property in the conclusion of
Banakh and Ravsky's Lemma 3.21 (arXiv:1003.5343), which is what their Example 3.22 uses. Following
that example, let `S` consist of `0` and the elements whose coefficient at the largest coordinate of
their support is negative, and let `σ` be the topology whose neighbourhoods of `x` are the sets
`x + (U ∩ S)`, `U` a `τ`-neighbourhood of `0`. Then `(G, σ)` is a Hausdorff countably compact
paratopological group that is not a topological group.

Banakh and Ravsky constructed it under their hypothesis TT; Fraga and Rodrigues observe that their
theorem gives TT in ZFC (their corollary on paratopological groups).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0852

open TopologyByExample.Wallace OpenProblems.ArhangelskiiTkachenkoGroups1

/-- A Hausdorff countably compact paratopological group that is not a topological group exists. -/
theorem proved : At241ZfcHausdorffCountablyCompactParaNotGroup :=
  continuumOrderedLimitTopology.at241_para

end TopologyByExample.OpenProblems.Solutions.TbeOp0852

end

end _Consolidated_003

-- Source: TbeOp1490.lean
section _Consolidated_004

/-!
# A Hausdorff countably compact paratopological group with non-countably-compact square

Problem TBE-OP-1490 (Arhangel'skii–Tkachenko, Open Problem 2.4.4) asks for a ZFC example of a
Hausdorff countably compact paratopological group `G` such that `G × G` is not countably
compact.

The group is the free abelian group `G` on the initial ordinal of `𝔠` with the Hausdorff countably
compact group topology `τ` of Fraga and Rodrigues (arXiv:2608.17317, preprint). Every injective
sequence in `G` has a subsequence converging along a free ultrafilter, in `τ`, to a basis vector
`e_i` with `i` above all coordinates of the sequence; this gives the property in the conclusion of
Banakh and Ravsky's Lemma 3.21 (arXiv:1003.5343), which is what their Example 3.22 uses. Following
that example, let `S` consist of `0` and the elements whose coefficient at the largest coordinate of
their support is negative, and let `σ` be the topology whose neighbourhoods of `x` are the sets
`x + (U ∩ S)`, `U` a `τ`-neighbourhood of `0`. Then `(G, σ)` is a Hausdorff countably compact
paratopological group that is not a topological group.

Its square is not countably compact: the antidiagonal `{(g, -g)}` is closed, infinite, and
discrete, since `S ∩ (-S) = {0}`. Banakh and Ravsky note that the square of any such example
fails to be countably compact (after their Problem 3.23); the direct argument here is ours.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1490

open TopologyByExample.Wallace OpenProblems.ArhangelskiiTkachenkoGroups1

/-- A Hausdorff countably compact paratopological group whose square is not countably compact
exists. -/
theorem proved : At244HausdorffCountablyCompactParaNonCountablyCompactSquare :=
  continuumOrderedLimitTopology.at244

end TopologyByExample.OpenProblems.Solutions.TbeOp1490

end

end _Consolidated_004

-- Source: TbeOp2253/Power.lean
section _Consolidated_005

/-!
# The countable power of Johnstone's dcpo is `C_σ`-determined

`isCSigmaDetermined_jPow`: the countable power `ℕ → J` of Johnstone's dcpo `J` (coordinatewise
order) is `C_σ`-determined. This is the case `I = ℕ` of Theorem 4.7 of Chen and He
(*Cσ-unique dcpos: intrinsic characterizations and counterexamples*, arXiv:2609.40191, preprint,
read directly), which answers Problem 9 of Zhao's problem list in Questions and Answers in
General Topology 40(2) (2022).

We verify the two hypotheses of `isCSigmaDetermined_of_gen`:

* the point `x` is the supremum of the increasing sequence `trunc n x`, which agrees with `x`
  truncated at height `n` in the coordinates `i < n` and is the minimal point `(col (x i), 0)`
  in the others; each `trunc n x` has a finite principal ideal (Chen–He use the finite-coordinate
  truncations `x^H` instead, whose principal ideals are quasicontinuous);
* a bounded irreducible set has a supremum: its coordinate projections are bounded irreducible
  sets of `J`, which have suprema (Chen–He, Proposition 4.5 and the strong completeness of the
  factors).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2253

open TopologyByExample.OpenProblems.QagtPartQ3 TopologyByExample.OpenProblems.Solutions.TbeOp0221
open TopologyByExample.OpenProblems.Solutions.TbeOp4380
open TopologyByExample.OpenProblems.Solutions.TbeOp4380.JPt
open TopologyByExample.OpenProblems.Solutions.TbeOp2253.JPt

/-- The coordinate projection of a directed set is directed. -/
theorem directedOn_eval {d : Set (ℕ → JPt)} (hdir : DirectedOn (· ≤ ·) d) (i : ℕ) :
    DirectedOn (· ≤ ·) (Function.eval i '' d) :=
  directedOn_image_of_monotone (Function.monotone_eval i) hdir

/-- The countable power of Johnstone's dcpo is a dcpo. -/
theorem isDcpo_jPow : IsDcpo (ℕ → JPt) := by
  intro d hne hdir'
  have hdir : DirectedOn (· ≤ ·) d := hdir'
  have h : ∀ i, ∃ s, IsLUB (Function.eval i '' d) s := fun i ↦ by
    obtain ⟨s, hs1, hs2⟩ := JPt.isDcpo _ (hne.image _) fun x hx y hy ↦ directedOn_eval hdir i
      x hx y hy
    exact ⟨s, fun x hx ↦ hs1 x hx, fun u hu ↦ hs2 u hu⟩
  choose s hs using h
  have hlub : IsLUB d s := isLUB_pi.2 hs
  exact ⟨s, fun x hx ↦ hlub.1 hx, fun u hu ↦ hlub.2 hu⟩

/-- Inverse images of Scott-closed sets under coordinate projections are Scott-closed. -/
theorem scottClosed_preimage_eval {F : Set JPt} (hF : ScottClosed F) (i : ℕ) :
    ScottClosed (Function.eval i ⁻¹' F : Set (ℕ → JPt)) := by
  refine ⟨fun a b hba ha ↦ hF.1 (hba i) ha, fun d hd hne hdir a ha ↦ ?_⟩
  exact hF.2 (image_subset_iff.2 hd) (hne.image _) (directedOn_eval hdir i) (isLUB_pi.1 ha i)

/-- Bounded irreducible sets of the countable power have suprema. -/
theorem exists_isLUB_jPow {A : Set (ℕ → JPt)} (hA : OrdIrred A) {z : ℕ → JPt}
    (hz : A ⊆ Iic z) : ∃ a, IsLUB A a := by
  have h : ∀ i, ∃ s, IsLUB (Function.eval i '' A) s := by
    intro i
    refine JPt.exists_isLUB_of_ordIrred ⟨hA.1.image _, fun F₁ F₂ h₁ h₂ hsub ↦ ?_⟩
      (u := z i) ?_
    · have hsub' : A ⊆ Function.eval i ⁻¹' F₁ ∪ Function.eval i ⁻¹' F₂ := fun x hx ↦
        hsub (mem_image_of_mem _ hx)
      rcases hA.2 _ _ (scottClosed_preimage_eval h₁ i) (scottClosed_preimage_eval h₂ i)
        hsub' with h | h
      · exact Or.inl (image_subset_iff.2 h)
      · exact Or.inr (image_subset_iff.2 h)
    · rintro _ ⟨x, hx, rfl⟩
      exact hz hx i
  choose s hs using h
  exact ⟨s, isLUB_pi.2 hs⟩

/-- Truncation of a point of `J` at height `n`. -/
def tr (n : ℕ) : JPt → JPt
  | fin m k => fin m (min k n)
  | inf m => fin m n

/-- The generators: coordinates `i < n` truncated at height `n`, the others minimal. -/
def trunc (n : ℕ) (x : ℕ → JPt) : ℕ → JPt := fun i ↦
  if i < n then tr n (x i) else fin (x i).col 0

/-- `(col y, 0)` lies below `y`. -/
theorem fin_col_zero_le (y : JPt) : fin y.col 0 ≤ y := by
  cases y with
  | fin m k => exact ⟨rfl, Nat.zero_le k⟩
  | inf m => exact Or.inl rfl

/-- `(col y, 0)` lies below every truncation of `y`. -/
theorem fin_col_zero_le_tr (n : ℕ) (y : JPt) : fin y.col 0 ≤ tr n y := by
  cases y with
  | fin m k => exact ⟨rfl, Nat.zero_le _⟩
  | inf m => exact ⟨rfl, Nat.zero_le _⟩

/-- Truncations are below the point. -/
theorem tr_le (n : ℕ) (y : JPt) : tr n y ≤ y := by
  cases y with
  | fin m k => exact ⟨rfl, min_le_left k n⟩
  | inf m => exact Or.inl rfl

/-- Truncations increase with the height. -/
theorem tr_mono {n n' : ℕ} (h : n ≤ n') (y : JPt) : tr n y ≤ tr n' y := by
  cases y with
  | fin m k => exact ⟨rfl, min_le_min_left k h⟩
  | inf m => exact ⟨rfl, h⟩

/-- The generators increase with `n`. -/
theorem trunc_mono (x : ℕ → JPt) : Monotone fun n ↦ trunc n x := by
  intro n n' h i
  simp only [trunc]
  by_cases hi : i < n
  · simp only [hi, lt_of_lt_of_le hi h, ↓reduceIte]
    exact tr_mono h _
  · simp only [hi, ↓reduceIte]
    by_cases hi' : i < n'
    · simp only [hi', ↓reduceIte]; exact fin_col_zero_le_tr _ _
    · simp only [hi', ↓reduceIte]; exact le_refl _

/-- The generators lie below the point. -/
theorem trunc_le (n : ℕ) (x : ℕ → JPt) : trunc n x ≤ x := by
  intro i
  simp only [trunc]
  split_ifs
  · exact tr_le _ _
  · exact fin_col_zero_le _

/-- A point is the supremum of its generators. -/
theorem isLUB_trunc (x : ℕ → JPt) : IsLUB (range fun n ↦ trunc n x) x := by
  refine ⟨?_, fun u hu ↦ ?_⟩
  · rintro _ ⟨n, rfl⟩; exact trunc_le n x
  intro i
  have hu' : ∀ n, trunc n x i ≤ u i := fun n ↦ hu ⟨n, rfl⟩ i
  cases hxi : x i with
  | fin m k =>
    have := hu' (max k i + 1)
    have hlt : i < max k i + 1 := by omega
    simp only [trunc, hlt, ↓reduceIte, hxi, tr] at this
    rwa [min_eq_left (by omega)] at this
  | inf m =>
    refine le_of_eq (eq_inf_of_unbounded fun N ↦ ⟨max N i + 1, by omega, ?_⟩).symm
    have := hu' (max N i + 1)
    have hlt : i < max N i + 1 := by omega
    simp only [trunc, hlt, ↓reduceIte, hxi, tr] at this
    exact this

/-- The generators have finite principal ideals. -/
theorem finite_Iic_trunc (n : ℕ) (x : ℕ → JPt) : (Iic (trunc n x)).Finite := by
  let r : (ℕ → JPt) → (Fin n → JPt) := fun f i ↦ f i
  have hfin : (univ.pi fun i : Fin n ↦ Iic (trunc n x i)).Finite := by
    refine Set.Finite.pi fun i ↦ ?_
    simp only [trunc, i.isLt, ↓reduceIte]
    cases x i with
    | fin m k => exact finite_Iic_fin _ _
    | inf m => exact finite_Iic_fin _ _
  refine Set.Finite.of_finite_image (f := r) (hfin.subset ?_) ?_
  · rintro _ ⟨f, hf, rfl⟩ i -
    exact hf i
  · intro f hf g hg hfg
    funext i
    by_cases hi : i < n
    · exact congrFun hfg ⟨i, hi⟩
    · have h1 := hf i
      have h2 := hg i
      simp only [trunc, hi, ↓reduceIte] at h1 h2
      rw [eq_of_le_fin_zero h1, eq_of_le_fin_zero h2]

/-- **Chen–He, Theorem 4.7 for `I = ℕ`.** The countable power of Johnstone's dcpo is
`C_σ`-determined. -/
theorem isCSigmaDetermined_jPow : IsCSigmaDetermined (ℕ → JPt) := by
  refine isCSigmaDetermined_of_gen isDcpo_jPow (fun x ↦ ?_) fun A _ hA z hz ↦
    exists_isLUB_jPow hA hz
  refine ⟨range fun n ↦ trunc n x, range_nonempty _, ?_, isLUB_trunc x, ?_⟩
  · exact directedOn_range.2 (trunc_mono x).directed_le
  · rintro _ ⟨n, rfl⟩; exact finite_Iic_trunc n x

end TopologyByExample.OpenProblems.Solutions.TbeOp2253

end

end _Consolidated_005

-- Source: TbeOp2334.lean
section _Consolidated_006

/-!
# Hausdorff countably compact paratopological groups need not be left precompact

Problem TBE-OP-2334 (Guran; Arhangel'skii–Tkachenko, Open Problem 2.4.3) asks whether every
Hausdorff countably compact paratopological group is left precompact.

The group is the free abelian group `G` on the initial ordinal of `𝔠` with the Hausdorff countably
compact group topology `τ` of Fraga and Rodrigues (arXiv:2608.17317, preprint). Every injective
sequence in `G` has a subsequence converging along a free ultrafilter, in `τ`, to a basis vector
`e_i` with `i` above all coordinates of the sequence; this gives the property in the conclusion of
Banakh and Ravsky's Lemma 3.21 (arXiv:1003.5343), which is what their Example 3.22 uses. Following
that example, let `S` consist of `0` and the elements whose coefficient at the largest coordinate of
their support is negative, and let `σ` be the topology whose neighbourhoods of `x` are the sets
`x + (U ∩ S)`, `U` a `τ`-neighbourhood of `0`. Then `(G, σ)` is a Hausdorff countably compact
paratopological group that is not a topological group.

It is not left precompact: for a finite set `F`, a basis vector `e_i` with `i` above all
coordinates of `F` does not lie in `F + S`. Banakh and Ravsky state that their example is not
left ω-precompact, and Fraga and Rodrigues record the negative answer to Guran's question; the
direct argument here is ours.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2334

open TopologyByExample.Wallace OpenProblems.ArhangelskiiTkachenkoGroups1

/-- Not every Hausdorff countably compact paratopological group is left precompact. -/
theorem disproved : ¬ At243GuranHausdorffCountablyCompactParaPrecompact :=
  continuumOrderedLimitTopology.not_at243

end TopologyByExample.OpenProblems.Solutions.TbeOp2334

end

end _Consolidated_006

-- Source: TbeOp2335.lean
section _Consolidated_007

/-!
# A regular countably compact cancellative semigroup with non-countably-compact square, in ZFC

Problem TBE-OP-2335 (Arhangel'skii–Tkachenko, *Topological Groups and Related Structures*, Open
Problem 2.5.3) asks for a ZFC example of a regular `T₁` countably compact cancellative topological
semigroup whose square is not countably compact.

Take the Hausdorff countably compact group topology of Fraga and Rodrigues (arXiv:2608.17317,
preprint) on the free abelian group `G` on the initial ordinal of `𝔠`, and the cone `T` of
elements whose coefficient at the largest coordinate of their support is positive (together
with `0`), with the subspace topology. Every injective sequence in `T` has a subsequence
converging along a free ultrafilter to a basis vector above its coordinates, which lies in `T`,
so `T` is countably compact. In `T × T` the pairs `(x, y)` with `x + y = e_{i₀}`, where `i₀` is
the second element of the index order, form a closed set whose first projection is countable and
infinite. Were `T × T` countably compact, that projection would be a countable countably compact
subset of `G`, hence finite, since in `G` every convergent sequence is eventually constant.

The argument for the square is the agents' own: no published source stating this answer was
found, and it is not claimed as new. The cone is the negative of the cone used by Banakh and
Ravsky (arXiv:1003.5343, Example 3.22).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2335

open TopologyByExample.Wallace OpenProblems.ArhangelskiiTkachenkoGroups1

/-- A regular `T₁` countably compact cancellative topological semigroup whose square is not
countably compact exists in ZFC. -/
theorem proved : At253ZfcRegularCountablyCompactCancelSemigroupNonCcSquare :=
  continuumOrderedLimitTopology.at253 exists_lt_iic_countable

end TopologyByExample.OpenProblems.Solutions.TbeOp2335

end

end _Consolidated_007

-- Source: TbeOp3920.lean
section _Consolidated_008

/-!
# Hausdorff countably compact paratopological groups need not be topologically periodic

Problem TBE-OP-3920 (Arhangel'skii–Tkachenko, Open Problem 2.4.1, second part) asks whether every
Hausdorff countably compact paratopological group is topologically periodic.

The group is the free abelian group `G` on the initial ordinal of `𝔠` with the Hausdorff countably
compact group topology `τ` of Fraga and Rodrigues (arXiv:2608.17317, preprint). Every injective
sequence in `G` has a subsequence converging along a free ultrafilter, in `τ`, to a basis vector
`e_i` with `i` above all coordinates of the sequence; this gives the property in the conclusion of
Banakh and Ravsky's Lemma 3.21 (arXiv:1003.5343), which is what their Example 3.22 uses. Following
that example, let `S` consist of `0` and the elements whose coefficient at the largest coordinate of
their support is negative, and let `σ` be the topology whose neighbourhoods of `x` are the sets
`x + (U ∩ S)`, `U` a `τ`-neighbourhood of `0`. Then `(G, σ)` is a Hausdorff countably compact
paratopological group that is not a topological group.

It is not topologically periodic: for a basis vector `e_j`, the open set `e_j + S` contains no
multiple `n e_j` with `n ≥ 2`. Banakh and Ravsky note this property of any such example (after
their Problem 3.23); the direct argument here is ours.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3920

open TopologyByExample.Wallace OpenProblems.ArhangelskiiTkachenkoGroups1

/-- Not every Hausdorff countably compact paratopological group is topologically periodic. -/
theorem disproved : ¬ At241HausdorffCountablyCompactParaTopologicallyPeriodic :=
  continuumOrderedLimitTopology.not_at241_periodic

end TopologyByExample.OpenProblems.Solutions.TbeOp3920

end

end _Consolidated_008
