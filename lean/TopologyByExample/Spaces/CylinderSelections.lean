/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CylinderHeights
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Finite selections from compact covers of the cylinder strip

The exceptional labels of any finite reply capturing the cylinder at
infinity form a countable set. Closing a countable set under this operation
lets us schedule all the requests needed to capture arbitrary compacta.
In contrast any Markov rule can guarantee only finitely many cylinders
in one turn.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology
open scoped OnePoint

namespace TopologyByExample.CylinderHeights

open CoverGames

private abbrev Cutoff := {r : ℚ // 0 < (r : ℝ) ∧ (r : ℝ) < 1}

private def footprint (r : Cutoff) (U : Set Space) :=
  interior {x : Base | ∀ p : Space, proj p = x → p.val.2.val.val < (r.val : ℝ) → p ∈ U}

private theorem above_mem {r : Cutoff} {U : Set Space} (hu : IsOpen U)
    {p : Space} (hp : p ∈ U) (hr : (r.val : ℝ) < p.val.2.val.val) :
    proj p ∈ footprint r U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨G, H, hg, hh, hx, hy, ht⟩ := isOpen_prod_iff.mp hv p.val.1 p.val.2 hp
  obtain ⟨a, _, rfl⟩ := LowerOpenUnit.isOpen_iff.mp hh
  refine mem_interior.mpr ⟨G, ?_, hg, hx⟩
  intro y hy' z hz hm
  exact ht ⟨show proj z ∈ G from hz.symm ▸ hy', hm.trans (hr.trans hy)⟩

private def labels (r : Cutoff) (U : Set Space) :=
  (Prod.fst '' (footprint r U)ᶜ)ᶜ

private theorem reply (C : Set (Set Space)) (hc : Legal .compact C)
    (n : ℕ) (r : Cutoff) (A : Set active) (ha : A.Finite) :
    ∃ F ⊆ C, F.Finite ∧ ∃ B : Set active, B.Countable ∧
      ∀ f : Fin n → Base, ∃ U ∈ F, (∀ i, f i ∈ footprint r U) ∧
        ∀ x : active, x ∈ A ∨ x ∉ B → x.val ∈ labels r U := by
  classical
  choose p hp hr _ using fun x : Base ↦ between x r.property.1.le le_rfl r.property.2
  obtain ⟨b, hb, hb'⟩ := exists_between r.property.2
  let t : LowerOpenUnit := ⟨⟨b, r.property.1.trans hb, hb'⟩⟩
  let z : active := ⟨∞, mem_insert _ _⟩
  let K := ⋃ x ∈ insert z A, range (cylinder x t)
  have hk : IsCompact K := (ha.insert z).isCompact_biUnion fun x _ ↦ compact_cylinder x t
  choose U hu hs using fun f : Fin n → Base ↦
    hc.2.2.2 (K ∪ range (p ∘ f)) (hk.union (finite_range _).isCompact)
  have hl (f) (x : active) (hx : x ∈ insert z A) : x.val ∈ labels r (U f) := by
    rintro ⟨⟨y, v⟩, he, rfl⟩
    exact he (above_mem (hc.2.1 _ (hu f))
      (hs f (Or.inl (mem_iUnion₂.mpr ⟨x, hx, mem_range_self v⟩))) hb)
  have hcount (f) : (active \ labels r (U f)).Countable :=
    concentrated (isClosedMap_fst_of_compactSpace _ isOpen_interior.isClosed_compl).isOpen_compl
      (hl f z (mem_insert _ _))
  let W (f : Fin n → Base) := ⋂ i, {g : Fin n → Base | g i ∈ footprint r (U f)}
  have hw (f) : IsOpen (W f) :=
    isOpen_iInter_of_finite fun i ↦ isOpen_interior.preimage (continuous_apply i)
  have hm (f) : f ∈ W f := by
    apply mem_iInter.mpr
    intro i
    have h := above_mem (hc.2.1 _ (hu f)) (hs f (Or.inr (mem_range_self i))) (hr (f i))
    change f i ∈ footprint r (U f)
    change proj (p (f i)) ∈ footprint r (U f) at h
    exact hp (f i) ▸ h
  obtain ⟨I, hi⟩ := isCompact_univ.elim_finite_subcover W hw
    (fun f _ ↦ mem_iUnion.mpr ⟨f, hm f⟩)
  let B : Set Labels := ⋃ f ∈ I, active \ labels r (U f)
  have hB : B.Countable := I.countable_toSet.biUnion fun f _ ↦ hcount f
  refine ⟨U '' I, image_subset_iff.mpr (fun f _ ↦ hu f), I.finite_toSet.image _,
    Subtype.val ⁻¹' B, hB.preimage Subtype.val_injective, ?_⟩
  intro f
  obtain ⟨g, hg, hfg⟩ := mem_iUnion₂.mp (hi (mem_univ f))
  refine ⟨_, mem_image_of_mem _ hg, mem_iInter.mp hfg, ?_⟩
  rintro x (hx | hx)
  · exact hl _ _ (Or.inr hx)
  exact by_contra fun hn ↦ hx (mem_iUnion₂.mpr ⟨g, hg, x.property, hn⟩)

private theorem close_requests {Y : Type} (B : ℕ → ℕ → Cutoff → Set Y → Set Y)
    (hc : ∀ m n r A, A.Finite → (B m n r A).Countable) :
    ∃ D : Set Y, D.Countable ∧ ∀ m n r A, A.Finite → A ⊆ D → B m n r A ⊆ D := by
  let step (S : Set Y) := S ∪ ⋃ m, ⋃ n, ⋃ r, ⋃ A ∈ {a | Set.Finite a ∧ a ⊆ S}, B m n r A
  let T (i : ℕ) := Nat.rec (motive := fun _ ↦ Set Y) ∅ (fun _ S ↦ step S) i
  have ht (i) : (T i).Countable := by
    induction i with
    | zero => exact countable_empty
    | succ i ih =>
      exact ih.union (countable_iUnion fun m ↦ countable_iUnion fun n ↦
        countable_iUnion fun r ↦ (countable_ofPred_finite_subset ih).biUnion
          fun A ha ↦ hc m n r A ha.1)
  have hm : Monotone T := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  refine ⟨⋃ i, T i, countable_iUnion ht, fun m n r A ha hA ↦ ?_⟩
  obtain ⟨i, hi⟩ := hm.directed_le.exists_mem_subset_of_finset_subset_biUnion
    (s := ha.toFinset) (by rwa [ha.coe_toFinset])
  rw [ha.coe_toFinset] at hi
  refine subset_iUnion_of_subset (i + 1) ?_
  intro x hx
  exact Or.inr (mem_iUnion.mpr ⟨m, mem_iUnion.mpr
    ⟨n, mem_iUnion.mpr ⟨r, mem_iUnion₂.mpr ⟨A, ⟨ha, hi⟩, hx⟩⟩⟩⟩)

private theorem bounded {K : Set Space} (hk : IsCompact K) :
    ∃ r : Cutoff, ∀ p ∈ K, p.val.2.val.val < (r.val : ℝ) := by
  rcases K.eq_empty_or_nonempty with rfl | hne
  · exact ⟨⟨1/2, by norm_num⟩, fun _ h ↦ h.elim⟩
  obtain ⟨a, _, hmax⟩ := LowerOpenUnit.exists_max_of_isCompact
    (hk.image height_cont) (hne.image _)
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn a.val.property.2
  exact ⟨⟨q, a.val.property.1.trans hq, hq'⟩, fun p hp ↦
    lt_of_le_of_lt (hmax p.val.2 (mem_image_of_mem _ hp)) hq⟩

/-- Schedule all requests on a countable set closed under exceptions. -/
theorem kMenger : Wins .compact .fin .sequence Space := by
  classical
  suffices h : ∀ C : ℕ → Set (Set Space), (∀ n, Legal .compact (C n)) →
      ∃ F : ℕ → Set (Set Space), (∀ n, F n ⊆ C n ∧ (F n).Finite) ∧
        Covers .compact (⋃ n, F n) by
    choose! F hf hc using h
    exact ⟨F, fun C D n hn ↦ by rw [funext fun i ↦ hn i trivial],
      fun C hC ↦ ⟨hf C hC, hc C hC⟩⟩
  intro C hc
  choose! F hf hfin B hb hs using fun m ↦ reply (C m) (hc m)
  obtain ⟨D, hd, hD⟩ := close_requests B hb
  let P := {A : Set active | A.Finite ∧ A ⊆ D}
  have : Countable P := (countable_ofPred_finite_subset hd).to_subtype
  have : Nonempty P := ⟨⟨∅, finite_empty, empty_subset _⟩⟩
  have : Nonempty Cutoff := ⟨⟨1/2, by norm_num⟩⟩
  obtain ⟨t, ht⟩ := exists_surjective_nat (ℕ × Cutoff × P)
  refine ⟨fun m ↦ F m (t m).1 (t m).2.1 (t m).2.2.val,
    fun m ↦ ⟨hf _ _ _ _ (t m).2.2.property.1, hfin _ _ _ _ (t m).2.2.property.1⟩, ?_⟩
  intro K hk
  change IsCompact K at hk
  obtain ⟨r, hr⟩ := bounded hk
  let A := (Subtype.val : active → _) ⁻¹' (Prod.fst '' (proj '' K))
  have ha : A.Finite := (labels_finite hk).preimage Subtype.val_injective.injOn
  let a : P := ⟨A ∩ D, ha.inter_of_left D, inter_subset_right⟩
  let E := {z ∈ proj '' K | z.1 ∉ active}
  have he : E.Finite := not_not.mp (projection hk)
  let : Fintype E := he.fintype
  let e := Fintype.equivFin E
  obtain ⟨m, hm⟩ := ht (Fintype.card E, r, a)
  obtain ⟨U, hu, htu, hl⟩ := hs m (Fintype.card E) r a.val a.property.1
    (fun i ↦ (e.symm i).val)
  refine ⟨U, mem_iUnion.mpr ⟨m, by rw [hm]; exact hu⟩, ?_⟩
  intro p hp
  suffices h : proj p ∈ footprint r U from interior_subset h p rfl (hr p hp)
  by_cases h : (proj p).1 ∈ active
  · let x : active := ⟨_, h⟩
    have hx : x ∈ A := mem_image_of_mem _ (mem_image_of_mem _ hp)
    have hx' : x.val ∈ labels r U := hl x (or_iff_not_imp_left.mpr fun hn he ↦
      hn ⟨hx, hD m _ _ _ a.property.1 a.property.2 he⟩)
    exact by_contra fun hn ↦ hx' ⟨_, hn, rfl⟩
  let y : E := ⟨_, mem_image_of_mem _ hp, h⟩
  have hy := htu (e y)
  rw [e.symm_apply_apply] at hy
  exact hy

private def level : LowerOpenUnit := ⟨⟨1/2, by norm_num, by norm_num⟩⟩

private def test (x : active) := range (cylinder x level)

private def avoid (y : Labels) := {U : Set Space | IsOpen U ∧ U ≠ univ ∧
  ∀ᶠ z in 𝓝 y, ∀ x : active, x.val = z → ¬ test x ⊆ U}

private theorem legal_avoid {y : Labels} (hy : y ∉ active) : Legal .compact (avoid y) := by
  have cov : Covers .compact (avoid y) := by
    intro K hk
    change IsCompact K at hk
    have h : {z ∈ proj '' K | z.1 ∉ active}.Finite := not_not.mp (projection hk)
    have : Infinite (Ultrafilter ℕ) := Infinite.of_injective _ Ultrafilter.pure_injective
    obtain ⟨v, hv⟩ := (h.image Prod.snd).exists_notMem
    have hv' : (y, v) ∉ proj '' K := fun hn ↦ hv ⟨_, ⟨hn, hy⟩, rfl⟩
    obtain ⟨U, V, hu, hv, hku, hyv, hd⟩ := normal_separation
      (hk.image cont).isClosed isClosed_singleton (disjoint_singleton_right.mpr hv')
    have hyV := singleton_subset_iff.mp hyv
    obtain ⟨p, hp, _⟩ := between (y, v) le_rfl le_rfl zero_lt_one
    refine ⟨proj ⁻¹' U, ⟨hu.preimage cont, ?_, ?_⟩, fun _ hx ↦ hku (mem_image_of_mem _ hx)⟩
    · intro he
      have hm : proj p ∈ U := (congrArg (p ∈ ·) he).mpr trivial
      exact disjoint_left.mp hd (hp ▸ hm) hyV
    have ht : Continuous (fun z : Labels ↦ (z, v)) := continuous_id.prodMk continuous_const
    filter_upwards [(ht.tendsto y).eventually (hv.eventually_mem hyV)] with z hz x he hs
    subst z
    exact disjoint_left.mp hd (hs (mem_range_self v)) hz
  obtain ⟨U, hu, _⟩ := cov _ isCompact_empty
  exact ⟨⟨U, hu⟩, fun _ h ↦ h.1, fun _ h ↦ h.2.1 rfl, cov⟩

/-- No Markov rule can guarantee all the intact cylinders over the course of a play. -/
theorem not_markovK : ¬Wins .compact .fin .current Space := by
  intro h
  obtain ⟨F, hm, hs⟩ := h.out
  let P (m : ℕ) := {z : Labels | ∃ x : active, x.val = z ∧
    ∀ C : Set (Set Space), Legal .compact C →
      ∃ U ∈ F (fun _ ↦ C) m, test x ⊆ U}
  have cover : active ⊆ ⋃ m, P m := by
    intro z hz
    let x : active := ⟨z, hz⟩
    by_contra hn
    have bad (m : ℕ) : ¬∀ C : Set (Set Space), Legal .compact C →
        ∃ U ∈ F (fun _ ↦ C) m, test x ⊆ U :=
      fun h ↦ hn (mem_iUnion.mpr ⟨m, x, rfl, h⟩)
    push Not at bad
    choose C hc he using bad
    obtain ⟨U, hu, hU⟩ := (hs C hc).2 (test x) (compact_cylinder x level)
    obtain ⟨m, hm'⟩ := mem_iUnion.mp hu
    rw [hm C (fun _ ↦ C m) m (fun i hi ↦ congrArg C hi)] at hm'
    exact he m U hm' hU
  have small (m) : closure (P m) ⊆ active := by
    intro y hy
    by_contra hn
    have hlegal := legal_avoid hn
    let R := F (fun _ ↦ avoid y) m
    obtain ⟨hr, hf⟩ := (hs (fun _ ↦ avoid y) (fun _ ↦ hlegal)).1 m
    change R.Finite at hf
    have ht : ∀ᶠ z in 𝓝 y, ∀ U ∈ R, ∀ x : active, x.val = z → ¬test x ⊆ U :=
      (eventually_all_finite hf).mpr fun _ h ↦ (hr h).2.2
    apply mem_closure_iff_frequently.mp hy
    filter_upwards [ht] with z hz
    rintro ⟨x, he, h⟩
    obtain ⟨U, hu, hU⟩ := h _ hlegal
    exact hz U hu x he hU
  have hfin (m) : (closure (P m)).Finite := by
    by_contra hn
    exact (Cardinal.cantor Cardinal.continuum).not_ge
      ((labels_large isClosed_closure hn).trans
        ((Cardinal.mk_le_mk_of_subset (small m)).trans active_small))
  exact active_uncountable ((countable_iUnion fun m ↦
    (hfin m).countable.mono subset_closure).mono cover)

end TopologyByExample.CylinderHeights
