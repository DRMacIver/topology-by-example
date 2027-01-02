/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SparseTwin002
public import TopologyByExample.Theorems.QuasiDefs
import Mathlib.Order.KonigLemma
import TopologyByExample.Theorems.QuasiPolish

/-!
# Convergent play and local compactness in the Smyth powerdomain

A marked compact set can be covered by the replies to finitely many continuations
of the simulated games. A branch through the resulting tree contradicts any
failure of a cover of the intersection to cover a whole level by finitely many
members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.SmythPowerdomain

variable {X : Type*} [TopologicalSpace X]

private theorem box_nhds {K : SmythPowerdomain X} {G : Set (SmythPowerdomain X)}
    (h : G ∈ 𝓝 K) : ∃ U : Set X, IsOpen U ∧ K.val ⊆ U ∧ box U ⊆ G := by
  obtain ⟨U, hu, hk, hs⟩ := exists_box_subset isOpen_interior
    (mem_interior_iff_mem_nhds.mpr h)
  exact ⟨U, hu, hk, hs.trans interior_subset⟩

private def point (x : X) : SmythPowerdomain X :=
  ⟨saturation {x}, ⟨x, mem_saturation_singleton x⟩, isCompact_saturation_singleton x,
    isSaturated_saturation _⟩

private theorem point_box {x : X} {U : Set X} (hu : IsOpen U) (hx : x ∈ U) : point x ∈ box U :=
  fun _ hy ↦ hy U ⟨hu, singleton_subset_iff.mpr hx⟩

private theorem union_nhds {x : X} {A : Set (SmythPowerdomain X)} (ha : A ∈ 𝓝 (point x)) :
    (⋃ K ∈ A, K.val) ∈ 𝓝 x := by
  obtain ⟨U, hu, hx, hs⟩ := box_nhds ha
  refine mem_of_superset (hu.mem_nhds (hx (mem_saturation_singleton x))) fun y hy ↦ ?_
  exact mem_iUnion₂.mpr ⟨point y, hs (point_box hu hy), mem_saturation_singleton y⟩

private theorem compact_box {L : Set X} (hl : IsCompact L) (hne : L.Nonempty) :
    IsCompact (box (saturation L)) := by
  let K : SmythPowerdomain X :=
    ⟨saturation L, hne.mono (subset_saturation L),
      IsCompact.saturation hl, isSaturated_saturation _⟩
  have he : box (saturation L) = saturation {K} := by
    rw [saturation_singleton_eq]
    exact Set.ext fun M ↦ (specLE_iff (K := K) (L := M)).symm
  rw [he]
  exact isCompact_saturation_singleton _

private theorem box_saturation_mem {K : SmythPowerdomain X} {L : Set X}
    (h : K.val ⊆ interior L) : box (saturation L) ∈ 𝓝 K :=
  mem_of_superset ((isOpen_box isOpen_interior).mem_nhds h)
    fun _ ht ↦ ht.trans (interior_subset.trans (subset_saturation L))

/-- Local compactness passes both ways between a space and its Smyth powerdomain. -/
public theorem locallyCompactSpace_iff : LocallyCompactSpace (SmythPowerdomain X) ↔
    LocallyCompactSpace X := by
  constructor
  · intro h
    refine ⟨fun x G hg ↦ ?_⟩
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hg
    obtain ⟨A, ha, hs, hc⟩ := h.local_compact_nhds (point x) _
      ((isOpen_box ho).mem_nhds (point_box ho hx))
    exact ⟨_, union_nhds ha, iUnion₂_subset fun _ hk ↦ (hs hk).trans hu, isCompact_biUnion_val hc⟩
  · intro h
    refine ⟨fun K G hg ↦ ?_⟩
    obtain ⟨U, hu, hk, hs⟩ := box_nhds hg
    obtain ⟨L, hl, hi, hsub⟩ := exists_compact_between K.isCompact hu hk
    have hsu : saturation L ⊆ U := fun _ hy ↦ hy U ⟨hu, hsub⟩
    exact ⟨box (saturation L), box_saturation_mem hi, fun _ ht ↦ hs (ht.trans hsu),
      compact_box hl (K.nonempty.mono (hi.trans interior_subset))⟩

/-- Weak local compactness passes both ways as well. -/
public theorem weaklyLocallyCompactSpace_iff : WeaklyLocallyCompactSpace (SmythPowerdomain X) ↔
    WeaklyLocallyCompactSpace X := by
  constructor
  · intro h
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨A, hc, ha⟩ := exists_compact_mem_nhds (point x)
    exact ⟨_, isCompact_biUnion_val hc, union_nhds ha⟩
  · intro h
    refine ⟨fun K ↦ ?_⟩
    obtain ⟨L, hl, hi⟩ := exists_compact_superset K.isCompact
    exact ⟨_, compact_box hl (K.nonempty.mono (hi.trans interior_subset)), box_saturation_mem hi⟩

section Tree

private abbrev History (X : Type*) (n : ℕ) := Fin n → X × Set X

variable (V : (n : ℕ) → History X n → X × Set X → Set X)

/-- The open part of the last reply. At the root the whole space is available. -/
private def reply : {n : ℕ} → History X n → Set X
  | 0, _ => univ
  | n + 1, h => interior (V n (h ∘ Fin.castSucc) (h (Fin.last n)))

private def region {n : ℕ} (F : Set (History X n)) : Set X := ⋃ h ∈ F, reply V h

private theorem region_open {n : ℕ} (F : Set (History X n)) : IsOpen (region V F) := by
  apply isOpen_biUnion
  intro h _
  cases n
  · exact isOpen_univ
  · exact isOpen_interior

private def Child {n : ℕ} (F : Set (History X n)) (h : History X (n + 1)) : Prop :=
  h ∘ Fin.castSucc ∈ F ∧ (h (Fin.last n)).2 ∈ 𝓝 (h (Fin.last n)).1 ∧
    (h (Fin.last n)).2 ⊆ reply V (h ∘ Fin.castSucc)

variable (hv : ∀ n t p, p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2)

include hv in
private theorem choose_children (n : ℕ) (F : Set (History X n))
    (p : SmythPowerdomain X × Set (SmythPowerdomain X)) :
    ∃ G : Set (History X (n + 1)), G.Finite ∧
      (p.2 ∈ 𝓝 p.1 → p.1.val ⊆ region V F →
        p.1.val ⊆ region V G ∧ box (region V G) ⊆ p.2 ∧ ∀ h ∈ G, Child V F h) := by
  classical
  by_cases h : p.2 ∈ 𝓝 p.1 ∧ p.1.val ⊆ region V F
  · obtain ⟨U, hu, hk, hs⟩ := box_nhds h.1
    let A := {t : History X (n + 1) | Child V F t ∧ (t (Fin.last n)).2 ⊆ U}
    have hc : p.1.val ⊆ ⋃ t : A, reply V t.val := by
      intro x hx
      obtain ⟨s, hsF, hxs⟩ := mem_iUnion₂.mp (h.2 hx)
      let q := (x, U ∩ reply V s)
      have hq : q.2 ∈ 𝓝 q.1 := by
        refine inter_mem (hu.mem_nhds (hk hx)) (IsOpen.mem_nhds ?_ hxs)
        cases n
        · exact isOpen_univ
        · exact isOpen_interior
      let t := Fin.snoc (α := fun _ ↦ X × Set X) s q
      have he : t ∘ Fin.castSucc = s :=
        by funext i; simp only [Function.comp_apply, t, Fin.snoc_castSucc]
      have he' : t (Fin.last n) = q := by simp only [t, Fin.snoc_last]
      have ht : t ∈ A := by
        change Child V F t ∧ _
        unfold Child
        rw [he, he']
        exact ⟨⟨hsF, hq, inter_subset_right⟩, inter_subset_left⟩
      refine mem_iUnion.mpr ⟨⟨t, ht⟩, ?_⟩
      change x ∈ reply V t
      rw [reply, he, he']
      exact mem_interior_iff_mem_nhds.mpr (hv n s q hq).1
    obtain ⟨T, hT⟩ := p.1.isCompact.elim_finite_subcover _ (fun _ ↦ isOpen_interior) hc
    let G := Subtype.val '' (T : Set A)
    have ha : G ⊆ A := image_subset_iff.mpr fun t _ ↦ t.property
    refine ⟨G, T.finite_toSet.image _, fun _ _ ↦ ⟨?_, ?_, fun t ht ↦ (ha ht).1⟩⟩
    · intro x hx
      obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.mp (hT hx)
      exact mem_iUnion₂.mpr ⟨t, mem_image_of_mem _ ht, hxt⟩
    · have hgu : region V G ⊆ U := by
        refine iUnion₂_subset fun t ht ↦ ?_
        exact interior_subset.trans
          ((hv n _ _ (ha ht).1.2.1).2.trans (ha ht).2)
      exact fun _ ht ↦ hs (ht.trans hgu)
  · exact ⟨∅, finite_empty, fun hp hf ↦ (h ⟨hp, hf⟩).elim⟩

variable (hw : ∀ p : ℕ → X × Set X, (∀ n, (p n).2 ∈ 𝓝 (p n).1) →
    (∀ n, (p (n + 1)).2 ⊆ V n (fun i ↦ p i) (p n)) →
    ∃ x, (∀ n, x ∈ (p n).2) ∧ ∀ U ∈ 𝓝 x, ∃ n, (p n).2 ⊆ U)

include hv hw in
private theorem cover_level (F : ∀ n, Set (History X n)) (hfin : ∀ n, (F n).Finite)
    (hc : ∀ n, ∀ h ∈ F (n + 1), Child V (F n) h) {ι : Type*} (U : ι → Set X)
    (hu : ∀ i, IsOpen (U i)) (hcov : (⋂ n, region V (F n)) ⊆ ⋃ i, U i) :
    ∃ n, ∃ S : Finset ι, region V (F n) ⊆ ⋃ i ∈ S, U i := by
  classical
  by_contra hn
  let bad (n : ℕ) := {t ∈ F n | ¬ ∃ S : Finset ι, reply V t ⊆ ⋃ i ∈ S, U i}
  have hne (n : ℕ) : (bad n).Nonempty := by
    by_contra hempty
    have h (t) (ht : t ∈ F n) : ∃ S : Finset ι, reply V t ⊆ ⋃ i ∈ S, U i := by
      by_contra hbad
      exact hempty ⟨t, ht, hbad⟩
    choose! S hs using h
    refine hn ⟨n, (hfin n).toFinset.biUnion S, iUnion₂_subset fun t ht ↦ (hs t ht).trans ?_⟩
    exact iUnion₂_subset fun i hi ↦ subset_iUnion₂ (s := fun i _ ↦ U i) i
      (Finset.mem_biUnion.mpr ⟨t, (hfin n).mem_toFinset.mpr ht, hi⟩)
  have down {n} (h : History X (n + 1)) (ht : h ∈ bad (n + 1)) :
      h ∘ Fin.castSucc ∈ bad n := by
    obtain ⟨hp, hq, hs⟩ := hc n h ht.1
    refine ⟨hp, ?_⟩
    rintro ⟨S, hS⟩
    exact ht.2 ⟨S, interior_subset.trans ((hv _ _ _ hq).2.trans (hs.trans hS))⟩
  have proj {i j} (hij : i ≤ j) (t : History X j) (ht : t ∈ bad j) :
      t ∘ Fin.castLE hij ∈ bad i := by
    induction hij with
    | refl => exact ht
    | step _ ih => exact ih _ (down _ ht)
  let A (n : ℕ) := ↥(bad n)
  have hA (n) : Finite (A n) :=
    Set.finite_coe_iff.mpr ((hfin n).subset fun _ ht ↦ ht.1)
  have hA' (n) : Nonempty (A n) := (hne n).to_subtype
  let π {i j} (hij : i ≤ j) (t : A j) : A i := ⟨_, proj hij t.val t.property⟩
  obtain ⟨f, hf⟩ := exists_seq_forall_proj_of_forall_finite (α := A) π
    (fun _ _ ↦ rfl) (fun _ _ _ _ _ _ ↦ rfl) (fun _ _ ↦ Set.toFinite _)
  let p (n : ℕ) := (f (n + 1)).val (Fin.last n)
  have he (n : ℕ) : (f (n + 1)).val ∘ Fin.castSucc = (f n).val :=
    congrArg Subtype.val (hf (Nat.le_succ n))
  have hchild (n : ℕ) : (p n).2 ∈ 𝓝 (p n).1 ∧ (p n).2 ⊆ reply V (f n).val := by
    have h := (hc n _ (f (n + 1)).property.1).2
    rw [he] at h
    exact h
  have hist (n : ℕ) : (f n).val = fun i : Fin n ↦ p i := by
    funext i
    exact congrArg (fun t : A (i.val + 1) ↦ t.val (Fin.last i.val)) (hf i.isLt)
  obtain ⟨x, hx, hb⟩ := hw p (fun n ↦ (hchild n).1) fun n ↦ by
    have h := (hchild (n + 1)).2
    rw [reply, he, hist n] at h
    exact h.trans interior_subset
  have hmem : x ∈ ⋂ n, region V (F n) := mem_iInter.mpr fun n ↦
    mem_iUnion₂.mpr ⟨_, (f n).property.1, (hchild n).2 (hx n)⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hmem)
  obtain ⟨n, hn'⟩ := hb _ ((hu i).mem_nhds hi)
  apply (f (n + 1)).property.2
  refine ⟨{i}, ?_⟩
  exact interior_subset.trans (((hv _ _ _ (hchild n).1).2.trans hn').trans
    (subset_iUnion₂ (s := fun i _ ↦ U i) _ (Finset.mem_singleton_self i)))

private abbrev Move (X : Type*) [TopologicalSpace X] :=
  SmythPowerdomain X × Set (SmythPowerdomain X)

/-- Reconstruct the level of the tree determined by the moves so far. -/
private def levels
    (S : ∀ n, Set (History X n) → Move X → Set (History X (n + 1))) :
    ∀ n, (Fin n → Move X) → Set (History X n)
  | 0, _ => {Fin.elim0}
  | n + 1, t => S n (levels S n (t ∘ Fin.castSucc)) (t (Fin.last n))

/-- The Smyth powerdomain preserves convergent strong Choquet strategies. -/
public theorem convergentlyStronglyChoquet (h : ConvergentlyStronglyChoquetSpace X) :
    ConvergentlyStronglyChoquetSpace (SmythPowerdomain X) := by
  classical
  obtain ⟨V, hv, hw⟩ := h
  choose S hfin hs using choose_children V hv
  let R (n : ℕ) (F : Set (History X n)) (p : Move X) :=
    if p.1.val ⊆ region V F then box (region V (S n F p)) else p.2
  refine ⟨fun n t ↦ R n (levels S n t), fun n t p hp ↦ ?_, fun p hp hn ↦ ?_⟩
  · unfold R
    beta_reduce
    split_ifs with h
    · obtain ⟨hk, hsub, _⟩ := hs n _ p hp h
      exact ⟨(isOpen_box (region_open V _)).mem_nhds hk, hsub⟩
    exact ⟨hp, Subset.rfl⟩
  let F (n : ℕ) := levels S n (fun i ↦ p i)
  have hf (n) : (F n).Finite := by
    cases n with
    | zero => exact finite_singleton _
    | succ n => exact hfin n (F n) (p n)
  have root : region V (F 0) = univ := by
    exact eq_univ_of_forall fun _ ↦ mem_iUnion₂.mpr ⟨Fin.elim0, rfl, trivial⟩
  have step (n : ℕ) (h : (p n).1.val ⊆ region V (F n)) :
      (p (n + 1)).2 ⊆ box (region V (F (n + 1))) := by
    have hh : (p (n + 1)).2 ⊆ R n (F n) (p n) := hn n
    rw [show R n (F n) (p n) = box (region V (F (n + 1))) from ite_eq_left h] at hh
    exact hh
  have hmem (n) : (p n).1.val ⊆ region V (F n) := by
    induction n with
    | zero => rw [root]; exact subset_univ _
    | succ n ih => exact step n ih (mem_of_mem_nhds (hp (n + 1)))
  have hc (n) : ∀ t ∈ F (n + 1), Child V (F n) t :=
    (hs n (F n) (p n) (hp n) (hmem n)).2.2
  let K := ⋂ n, region V (F n)
  have hne : K.Nonempty := by
    by_contra he
    have hempty : K ⊆ ⋃ _ : Unit, (∅ : Set X) := fun x hx ↦ (he ⟨x, hx⟩).elim
    obtain ⟨n, T, ht⟩ := cover_level V hv hw F hf hc _ (fun _ ↦ isOpen_empty) hempty
    obtain ⟨x, hx⟩ := (p n).1.nonempty
    obtain ⟨_, _, hfalse⟩ := mem_iUnion₂.mp (ht (hmem n hx))
    exact hfalse
  have hcompact : IsCompact K := by
    refine isCompact_of_finite_subcover fun U hu hU ↦ ?_
    obtain ⟨n, T, ht⟩ := cover_level V hv hw F hf hc U hu hU
    exact ⟨T, (iInter_subset _ n).trans ht⟩
  have hsat : IsSaturated K :=
    Subset.antisymm (fun _ hx ↦ mem_iInter.mpr fun n ↦ hx _
      ⟨region_open V (F n), iInter_subset _ n⟩) (subset_saturation _)
  refine ⟨⟨K, hne, hcompact, hsat⟩, fun n ↦ ?_, fun G hg ↦ ?_⟩
  · exact (hs n (F n) (p n) (hp n) (hmem n)).2.1
      (show K ⊆ region V (F (n + 1)) from iInter_subset _ _)
  · obtain ⟨U, hu, hk, hsU⟩ := box_nhds hg
    have hu' : K ⊆ ⋃ _ : Unit, U := fun _ hx ↦ mem_iUnion.mpr ⟨(), hk hx⟩
    obtain ⟨n, T, ht⟩ := cover_level V hv hw F hf hc _ (fun _ ↦ hu) hu'
    have hsub : region V (F n) ⊆ U := ht.trans (iUnion₂_subset fun _ _ ↦ Subset.rfl)
    have hn' : (p n).2 ⊆ box (region V (F n)) := by
      cases n with
      | zero => rw [root]; exact fun _ _ ↦ subset_univ _
      | succ n => exact step n (hmem n)
    exact ⟨n, fun _ hx ↦ hsU ((hn' hx).trans hsub)⟩

end Tree

/-- The Smyth powerdomain of a nonempty space is nonempty. -/
public theorem nonempty_of_nonempty [Nonempty X] : Nonempty (SmythPowerdomain X) :=
  ⟨point (Classical.arbitrary X)⟩

/-- Saturations of singletons distinguish points of a T₀ space. -/
public theorem countable_of_countable (h : T0Space X) (hc : Countable (SmythPowerdomain X)) :
    Countable X := by
  apply Function.Injective.countable (f := point (X := X))
  intro x y he
  have hs : saturation {x} = saturation {y} := congrArg val he
  have hx : x ∈ saturation {y} := hs ▸ mem_saturation_singleton x
  have hy : y ∈ saturation {x} := hs.symm ▸ mem_saturation_singleton y
  rw [saturation_singleton_eq] at hx hy
  exact SpecLE.antisymm hy hx

/-- Quasi-Polishness passes to the Smyth powerdomain by the game characterisation. -/
public theorem quasiPolish (h : QuasiPolishSpace X) : QuasiPolishSpace (SmythPowerdomain X) := by
  have : SecondCountableTopology X := h.secondCountable
  exact QuasiPolishSpace.game_iff.mpr ⟨secondCountableTopology, t0Space,
    convergentlyStronglyChoquet h.complete.convergentlyStronglyChoquet⟩

end TopologyByExample.SmythPowerdomain

end
