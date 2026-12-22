/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Suslin
public import TopologyByExample.Spaces.CompactHausdorffBatch8QSetCompacta

/-!
# The finite selections for the Corson construction

The isolated points of a Mrówka space over a Q-set are replaced by copies of
a compact hereditarily Lindelöf space. After taking countable subcovers inside
each copy, a single eventual bound gives the required finite selections.
This uses the replacement idea of Watson, Proc. Amer. Math. Soc. 98 (1986), 676–680.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.GruenhageKoszmider

open CardinalCharacteristics MrowkaQSetConstruction

private theorem card_omegaOne : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega (1 : Ordinal.{0})).ToType = ℵ₁
  rw [mk_toType, Ordinal.card_omega]

/-- Every subset of the tips of the Cantor tree is closed. -/
private theorem closed_tips (S : Set cantorQ) :
    IsClosed (MrowkaQSet.tip '' S) := by
  rw [← isOpen_compl_iff, MrowkaQSet.isOpen_iff_forall_tip]
  intro q hq
  refine ⟨0, ?_⟩
  rintro _ hx ⟨p, hp, rfl⟩
  rw [MrowkaQSet.mem_basicNbhd_tip_iff] at hx
  exact hq ⟨p, hp, congrArg _ hx⟩

/-- Branch labels of the tips and of the levels. On sufficiently late levels
these agree on any specified initial segment, uniformly in the tip. -/
def Labelled (X : OmegaOne → Set ℕ) : Prop :=
  ∃ (q : OmegaOne → ℕ → Bool) (p : ℕ → ℕ → Bool), Function.Injective q ∧
    ∀ k, ∃ l, ∀ n ≥ l, ∀ a, n ∈ X a → ∀ i < k, p n i = q a i

/-- A separated almost disjoint family indexed by `ω₁`, from the normality of the
Mrówka space on a set of `ℵ₁` branches. -/
theorem supports (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hCH : Cardinal.continuum.{0} ≠ ℵ₁) :
    ∃ X : OmegaOne → Set ℕ, (∀ a k, ∃ n ≥ k, n ∈ X a) ∧
      (∀ S : Set OmegaOne, ∃ u : Set ℕ, ∀ a, ∃ k, ∀ n ≥ k, n ∈ X a → (n ∈ u ↔ a ∈ S)) ∧
      Labelled X := by
  have := MrowkaQSet.completelyNormalSpace hMA hCH cantorQ_card.le
  obtain ⟨e⟩ := Cardinal.eq.1 (card_omegaOne.trans cantorQ_card.symm)
  obtain ⟨c, hc⟩ := Countable.exists_injective_nat (List Bool)
  let f (a : OmegaOne) (n : ℕ) := c (branchPrefix (e a).val n)
  refine ⟨fun a ↦ range (f a), fun a k ↦ ?_, fun S ↦ ?_, ?_⟩
  · have hi : Function.Injective (f a) := fun _ _ h ↦ (branchPrefix_eq_iff _ _ _ _).1 (hc h) |>.1
    obtain ⟨n, hn, hkn⟩ := (infinite_range_of_injective hi).exists_gt k
    exact ⟨n, hkn.le, hn⟩
  · let T := e '' S
    have hd : Disjoint (MrowkaQSet.tip '' T) (MrowkaQSet.tip '' Tᶜ) :=
      disjoint_image_of_injective (fun _ _ h ↦ MrowkaQSet.tip.inj h) disjoint_compl_right
    obtain ⟨U, V, hu, hv, hs, ht, hdis⟩ := normal_separation (closed_tips T) (closed_tips Tᶜ) hd
    refine ⟨c '' (MrowkaQSet.node ⁻¹' U), fun a ↦ ?_⟩
    have he : e a ∈ T ↔ a ∈ S := e.injective.mem_set_image
    have hk : ∃ k, ∀ m ≥ k, f a m ∈ c '' (MrowkaQSet.node ⁻¹' U) ↔ a ∈ S := by
      by_cases ha : a ∈ S
      · obtain ⟨k, hk⟩ := MrowkaQSet.isOpen_iff_forall_tip.1 hu (e a)
          (hs (mem_image_of_mem _ (he.2 ha)))
        exact ⟨k, fun m hm ↦ iff_of_true
          ⟨_, hk ((MrowkaQSet.mem_basicNbhd_node_iff _ _ _).2 ⟨m, hm, rfl⟩), rfl⟩ ha⟩
      · obtain ⟨k, hk⟩ := MrowkaQSet.isOpen_iff_forall_tip.1 hv (e a)
          (ht (mem_image_of_mem _ (mt he.1 ha)))
        refine ⟨k, fun m hm ↦ iff_of_false ?_ ha⟩
        rintro ⟨s, hsU, hse⟩
        exact disjoint_left.1 hdis hsU
          (hk ((MrowkaQSet.mem_basicNbhd_node_iff _ _ _).2 ⟨m, hm, hc hse⟩))
    obtain ⟨k, hk⟩ := hk
    obtain ⟨l, hl⟩ := ((finite_lt_nat k).image (f a)).bddAbove
    refine ⟨l + 1, ?_⟩
    rintro _ hn ⟨m, rfl⟩
    exact hk m (le_of_not_gt fun h ↦ Nat.not_succ_le_self _ (hn.trans (hl ⟨m, h, rfl⟩)))
  · let p := fun n (i : ℕ) ↦ ((Function.invFun c n)[i]?).getD false
    refine ⟨fun a ↦ (e a).val, p, Subtype.val_injective.comp e.injective, fun k ↦ ?_⟩
    let D := fun m ↦ range (fun w : Fin m → Bool ↦ c (List.ofFn w))
    obtain ⟨l, hl⟩ := ((finite_lt_nat k).biUnion (t := D) fun _ _ ↦ finite_range _).bddAbove
    refine ⟨l + 1, ?_⟩
    rintro _ hn a ⟨m, rfl⟩ i hi
    have hkm : k ≤ m := by
      by_contra! hm
      exact Nat.not_succ_le_self _ (hn.trans (hl (mem_iUnion₂.2
        ⟨m, hm, fun j ↦ (e a).val j, rfl⟩)))
    have him := hi.trans_le hkm
    simp [p, f, Function.leftInverse_invFun hc _, branchPrefix, him]

/-- A countable subcover of a union of compact open sets exhausts each of the
original sets in finitely many steps. -/
private theorem finite_stages {Y : Type} [TopologicalSpace Y] [HereditarilyLindelofSpace Y]
    (C : OmegaOne → Set Y) (ho : ∀ a, IsOpen (C a)) (hc : ∀ a, IsCompact (C a))
    (D : Set OmegaOne) :
    ∃ F : ℕ → Set OmegaOne, (∀ i, (F i).Finite) ∧ (∀ i, F i ⊆ D) ∧
      ∀ a, ∃ k, ∀ i ≥ k, a ∈ D → C a ⊆ ⋃ b ∈ F i, C b := by
  obtain ⟨B, hBD, hB, hcov⟩ := (HereditarilyLindelofSpace.isLindelof
    (⋃ a ∈ D, C a)).elim_countable_subcover_image (fun a _ ↦ ho a) Subset.rfl
  have := hB.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat B
  let F (i : ℕ) := Subtype.val '' (e ⁻¹' {j | j ≤ i})
  refine ⟨F, fun i ↦ ((finite_le_nat i).preimage he.injOn).image _,
    fun _ _ ⟨b, _, hb⟩ ↦ hb ▸ hBD b.property, fun a ↦ ?_⟩
  by_cases ha : a ∈ D
  · have hs : C a ⊆ ⋃ b : B, C b := by
      rw [iUnion_subtype]
      exact (subset_biUnion_of_mem ha).trans hcov
    obtain ⟨t, ht⟩ := (hc a).elim_finite_subcover (fun b : B ↦ C b) (fun b ↦ ho b) hs
    obtain ⟨k, hk⟩ := (t.finite_toSet.image e).bddAbove
    refine ⟨k, fun i hi _ x hx ↦ ?_⟩
    obtain ⟨b, hb, hbx⟩ := mem_iUnion₂.1 (ht hx)
    exact mem_iUnion₂.2 ⟨b, ⟨b, (hk ⟨b, hb, rfl⟩).trans hi, rfl⟩, hbx⟩
  · exact ⟨0, fun _ _ h ↦ (ha h).elim⟩

/-- Use an eventual bound for `ℵ₁` functions to select one finite stage per level. -/
theorem finite_selections {Y : Type} [TopologicalSpace Y] [HereditarilyLindelofSpace Y]
    (hb : ℵ₁ < boundingNumber) (C : OmegaOne → Set Y)
    (ho : ∀ a, IsOpen (C a)) (hc : ∀ a, IsCompact (C a)) (D : ℕ → Set OmegaOne) :
    ∃ F : ℕ → Set OmegaOne, (∀ n, (F n).Finite) ∧ (∀ n, F n ⊆ D n) ∧
      ∀ a, ∃ k, ∀ n ≥ k, a ∈ D n → C a ⊆ ⋃ b ∈ F n, C b := by
  choose R hf hs hR using fun n ↦ finite_stages C ho hc (D n)
  choose f hfun using fun a n ↦ hR n a
  have hcard : #(range f) < boundingNumber :=
    mk_range_le.trans_lt (card_omegaOne.trans_lt hb)
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt hcard
  refine ⟨fun n ↦ R n (g n), fun n ↦ hf n _, fun n ↦ hs n _, fun a ↦ ?_⟩
  obtain ⟨k, hk⟩ := eventually_atTop.1 (hg (f a) (mem_range_self a))
  exact ⟨k, fun n hn ↦ hfun a n (g n) (hk n hn)⟩

/-- The Suslin image supplies a fixed compact level, and `MA(σ-centred)` with `¬CH`
gives the supports and the common bound needed for the selections. -/
theorem exists_system (hST : SuslinLine.ExistsBinarySouslinTree)
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull) (hCH : Cardinal.continuum.{0} ≠ ℵ₁) :
    ∃ G : System OmegaOne, (∀ n, HereditarilyLindelofSpace (G.L n).Pt) ∧
      (∀ n x, {w | x ∈ (G.L n).cone w}.Countable) ∧ Labelled G.X := by
  obtain ⟨L, hL, hne, hcnt⟩ := exists_layer hST
  obtain ⟨X, hu, hs, hl⟩ := supports hMA hCH
  have hb : ℵ₁ < boundingNumber := by
    rw [boundingNumber_eq_continuum_of_p_eq_c
      (SetTheory.pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred hMA)]
    exact lt_of_le_of_ne aleph_one_le_continuum hCH.symm
  refine ⟨{ Label := Option OmegaOne, L := fun _ ↦ L, X := X, unbounded := hu,
            split := hs, word := fun a _ ↦ some a, nonempty := fun a _ _ ↦ hne a,
            inj := fun _ ↦ (Option.some_injective _).injOn, cover := ?_ },
    fun _ ↦ hL, fun _ ↦ hcnt, hl⟩
  intro S
  obtain ⟨F, hf, hsub, hcov⟩ := finite_selections hb (fun a ↦ L.cone (some a))
    (fun _ ↦ (L.clopen _).isOpen) (fun _ ↦ (L.clopen _).isClosed.isCompact)
    (fun n ↦ {b | b ∈ S ∧ n ∈ X b})
  refine ⟨F, hf, hsub, fun a ha ↦ ?_⟩
  obtain ⟨k, hk⟩ := hcov a
  exact ⟨k, fun n hn hna ↦ hk n hn ⟨ha, hna⟩⟩

end TopologyByExample.GruenhageKoszmider
