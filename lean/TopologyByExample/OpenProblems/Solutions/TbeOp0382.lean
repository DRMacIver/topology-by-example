/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.Solutions.TbeOp0382.Cost
public import TopologyByExample.OpenProblems.Solutions.TbeOp0382.Labels

/-!
# A non-pseudocompact ccc space without remote points

For Dow's question (TBE-OP-0382), use countably many copies of the same compact
space of edge labels. A remote point would force a bound on each label, varying
with the copy. The obstruction in `triangle_bounds` rules this out. The same
space is Lindelöf, giving a negative answer to TBE-OP-2153. It also refutes the
conclusion of TBE-OP-0985 in ZFC, so that implication is equivalent to the
negation of the continuum hypothesis.

For background on the finite choices for remote points and ultrapower cofinality,
see Alan Dow, *Two results on special points*, §§1–2.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0382

open Filter Set Topology Cardinal OpenProblems
open scoped OnePoint

variable {W : Type} {c : W → W → W → ℕ}

/-- In each copy, prescribe a single coordinate to be infinite. -/
private theorem infinite_nowhere_dense (e : ℕ → W × W) :
    IsNowhereDense {z : ℕ × allowed c | z.2.val (e z.1) = ∞} := by
  have hclosed : IsClosed {z : ℕ × allowed c | z.2.val (e z.1) = ∞} := by
    apply isOpen_compl_iff.mp
    apply isOpen_prod_iff.mpr
    intro n x hx
    let O := {y : allowed c | y.val (e n) = ∞}
    have ho : IsClosed O :=
      isClosed_eq ((continuous_apply _).comp continuous_subtypeVal) continuous_const
    refine ⟨{n}, Oᶜ, isOpen_discrete _, ho.isOpen_compl, rfl, hx, ?_⟩
    rintro ⟨m,y⟩ ⟨hm, hy⟩
    change m = n at hm
    subst m
    exact hy
  apply hclosed.isNowhereDense_iff.mpr
  apply eq_empty_of_forall_notMem
  rintro ⟨n,x⟩ hx
  obtain ⟨u, v, _, hv, hn, h, hsub⟩ := isOpen_prod_iff.mp isOpen_interior n x hx
  obtain ⟨y, hy, hfin⟩ := finite_label hv h (e n)
  exact hfin (interior_subset (hsub (show (n,y) ∈ u ×ˢ v from ⟨hn, hy⟩)))

/-- A compact subset of the label space avoiding infinity lies below a finite bound. -/
private theorem compact_bound {S : Set (OnePoint ℕ)} (hS : IsCompact S) (h : ∞ ∉ S) :
    ∃ m : ℕ, ∀ x ∈ S, ∃ k : ℕ, k ≤ m ∧ ↑k = x := by
  have hc := ((OnePoint.isClosed_iff_of_notMem h).mp hS.isClosed).2
  obtain ⟨m, hm⟩ := (isCompact_iff_finite.mp hc).bddAbove
  refine ⟨m, fun x hx => ?_⟩
  obtain ⟨k, rfl⟩ := OnePoint.ne_infty_iff_exists.mp (show x ≠ ∞ by
    intro he
    exact h (he ▸ hx))
  exact ⟨k, hm (show k ∈ OnePoint.some ⁻¹' S from hx), rfl⟩

/-- A remote limit of an ultrafilter would give a finite bound on a chosen edge,
depending only on the summand, on a member of the ultrafilter. -/
private theorem edge_bound {p : StoneCech (ℕ × allowed c)} (hp : IsRemotePoint p)
    {L : Ultrafilter (ℕ × allowed c)}
    (hL : Tendsto stoneCechUnit (L : Filter (ℕ × allowed c)) (𝓝 p))
    (e : ℕ → W × W) :
    ∃ f : ℕ → ℕ, ∀ᶠ z in (L : Filter (ℕ × allowed c)),
      ∃ k : ℕ, k ≤ f z.1 ∧ ↑k = z.2.val (e z.1) := by
  let D := {z : ℕ × allowed c | z.2.val (e z.1) = ∞}
  have hD : p ∉ closure (stoneCechUnit '' D) := hp.2 D (infinite_nowhere_dense e)
  obtain ⟨C, hC, hclosed, hsub⟩ :=
    exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hD)
  have hb (n : ℕ) : ∃ m : ℕ, ∀ x : allowed c, stoneCechUnit (n, x) ∈ C →
      ∃ k : ℕ, k ≤ m ∧ ↑k = x.val (e n) := by
    let A := {x : allowed c | stoneCechUnit (n, x) ∈ C}
    have hA : IsClosed A := hclosed.preimage
      (continuous_stoneCechUnit.comp (continuous_const.prodMk continuous_id))
    let g (x : allowed c) := x.val (e n)
    have hg : Continuous g := (continuous_apply _).comp continuous_subtypeVal
    have hn : ∞ ∉ g '' A := by
      rintro ⟨x, hx, he⟩
      exact hsub hx (subset_closure (mem_image_of_mem stoneCechUnit (show (n,x) ∈ D from he)))
    obtain ⟨m, hm⟩ := compact_bound (hA.isCompact.image hg) hn
    exact ⟨m, fun x hx => hm _ (mem_image_of_mem g hx)⟩
  choose f hf using hb
  refine ⟨f, ?_⟩
  filter_upwards [hL hC] with z hz
  exact hf _ _ hz

/-- An ultrafilter on the domain with a prescribed limit in its compactification. -/
private theorem lift_point {X : Type} [TopologicalSpace X] (p : StoneCech X) :
    ∃ L : Ultrafilter X, Tendsto stoneCechUnit (L : Filter X) (𝓝 p) := by
  have : (comap stoneCechUnit (𝓝 p)).NeBot := by
    rw [← map_neBot_iff stoneCechUnit, map_comap]
    exact denseRange_stoneCechUnit.nhdsWithin_neBot p
  exact ⟨Ultrafilter.of _, tendsto_iff_comap.mpr (Ultrafilter.of_le _)⟩

/-- Even for a countable sum of copies of one compact ccc Hausdorff space, there
need not be any remote point. -/
theorem compact_example :
    ∃ (K : Type) (_ : TopologicalSpace K), Nonempty K ∧ CompactSpace K ∧ T2Space K ∧
      topCellularity (ℕ × K) ≤ ℵ₀ ∧ ∀ p : StoneCech (ℕ × K), ¬ IsRemotePoint p := by
  obtain ⟨V, t, ht⟩ := triangle_bounds
  let c (i j k : ℕ × V) := t i.2 j.2 k.2 i.1
  let e (a b : V) (n : ℕ) : (ℕ × V) × (ℕ × V) := ((n, a), (n, b))
  refine ⟨allowed c, inferInstance, inferInstance, inferInstance, inferInstance,
    cellularity c, ?_⟩
  intro p hp
  obtain ⟨L, hL⟩ := lift_point p
  choose f hf using fun a b => edge_bound hp hL (e a b)
  obtain ⟨a, b, d, habd⟩ := ht (L.map Prod.fst) f
  rw [Ultrafilter.coe_map, eventually_map] at habd
  obtain ⟨z, h, ha, hb, hd⟩ :=
    (habd.and ((hf a b).and ((hf a d).and (hf b d)))).exists
  have hlow (i j : V) (hl : ∃ k : ℕ, k ≤ f i j z.1 ∧ ↑k = z.2.val (e i j z.1))
      (hlt : f i j z.1 < t a b d z.1) : z.2.val (e i j z.1) ∈ low (t a b d z.1) := by
    obtain ⟨k, hk, heq⟩ := hl
    exact ⟨k, hk.trans_lt hlt, heq⟩
  exact z.2.property (z.1,a) (z.1,b) (z.1,d)
    ⟨hlow a b ha h.1, hlow a d hb h.2.1, hlow b d hd h.2.2⟩

private theorem unbounded (K : Type) [TopologicalSpace K] [Nonempty K] :
    ¬ PseudocompactSpace (ℕ × K) := by
  intro h
  let f : C(ℕ × K, ℝ) :=
    ⟨fun z => z.1, (continuous_of_discreteTopology (f := Nat.cast)).comp continuous_fst⟩
  obtain ⟨r, hr⟩ := (h.bddAbove_and_bddBelow_range f).1
  obtain ⟨n, hn⟩ := exists_nat_gt r
  exact hn.not_ge (hr (mem_range_self (f := f) (n, Classical.arbitrary K)))

/-- TBE-OP-0382. -/
theorem ccc_nonpseudocompact_no_remote :
    BetaNatAndUltrafilters.CccNonPseudocompactNoRemotePoints := by
  obtain ⟨K, hK, hne, hc, h₂, hccc, hp⟩ := compact_example
  exact ⟨ℕ × K, inferInstance, inferInstance, hccc, unbounded K, hp⟩

/-- TBE-OP-2153. -/
theorem not_lindelof_noncompact_has_remote :
    ¬ PorterWoodsMonkSetTheory.LindelofNonCompactHasRemotePoint := by
  obtain ⟨K, hK, hne, hc, h₂, _, hp⟩ := compact_example
  intro h
  have hn : ¬ CompactSpace (ℕ × K) := fun _ => unbounded K inferInstance
  obtain ⟨p, hremote⟩ := h (ℕ × K) inferInstance inferInstance hn
  exact hp p hremote

private theorem ccc_image {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : topCellularity X ≤ ℵ₀) {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) : topCellularity Y ≤ ℵ₀ := by
  refine le_trans ?_ hX
  apply csSup_le'
  rintro _ ⟨F, hF, hdisj, rfl⟩
  apply le_csSup
  · refine ⟨#(Set X), ?_⟩
    rintro _ ⟨G, _, _, rfl⟩
    exact mk_set_le G
  refine ⟨preimage f '' F, ?_, ?_, mk_image_eq hs.preimage_injective⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact ⟨(hF _ hU).1.preimage hf, (hF _ hU).2.preimage hs⟩
  · apply pairwiseDisjoint_iff.mpr
    rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩ ⟨x, hx, hy⟩
    exact congrArg (preimage f) (pairwiseDisjoint_iff.mp hdisj hU hV ⟨f x, hx, hy⟩)

/-- The conclusion in Dow's question fails in ZFC, hence also assuming CH. -/
theorem not_remote_of_open_ccc :
    ¬ ∀ (X : Type) [TopologicalSpace X], T35Space X → ¬ PseudocompactSpace X →
      (∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ topCellularity ↥U ≤ (ℵ₀ : Cardinal.{0}) ∧
        ¬ PseudocompactSpace ↥(closure U)) →
      ∃ p : StoneCech X, IsRemotePoint p := by
  intro h
  obtain ⟨K, hK, hne, hc, h₂, hccc, hp⟩ := compact_example
  let e := Homeomorph.Set.univ (ℕ × K)
  have hn : ¬ PseudocompactSpace (closure (univ : Set (ℕ × K))) := by
    rw [closure_univ]
    intro h'
    exact unbounded K (PseudocompactSpace.of_surjective e.continuous e.surjective)
  obtain ⟨p, hremote⟩ := h (ℕ × K) inferInstance (unbounded K)
    ⟨univ, isOpen_univ, univ_nonempty, ccc_image hccc e.symm.continuous e.symm.surjective, hn⟩
  exact hp p hremote

/-- Reduction for TBE-OP-0985. The whole space is the required open ccc subspace.
This identifies the conditional assertion with the failure of CH. -/
theorem dow_conditional_iff_not_ch :
    PearlTopologyProceedings1.PearlNewClassicDowChOpenCccHasRemotePoints ↔
      (𝔠 : Cardinal.{0}) ≠ Cardinal.aleph 1 := by
  exact ⟨fun h hCH => not_remote_of_open_ccc (h hCH), fun h hCH => False.elim (h hCH)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0382
