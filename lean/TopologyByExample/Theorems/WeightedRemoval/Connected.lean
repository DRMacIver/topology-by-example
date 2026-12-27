/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeightedRemoval.Stable
public import TopologyByExample.Theorems.PolishBiconnectedSeparators

/-!
# Positive deletions preserving connectedness

Prescribe a basic open on each side of a cut. Stabilizing these
prescriptions permits comparisons of only two cuts at a time.
The P-ideal bound enters when combining countably many cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.WeightedRemoval

open Set

open Topology TopologicalSpace Filter

namespace Ideal

variable {X : Type*} [TopologicalSpace X] {I : Ideal X} {A : Set X}

/-- Two disjoint open sides whose union misses at most the specified deletion. -/
private structure Cut (D U V : Set X) : Prop where
  left : IsOpen U
  right : IsOpen V
  disj : Disjoint U V
  cover : Dᶜ ⊆ U ∪ V

private def Allows (U V D : Set X) : Prop :=
  ∃ P R, Cut D P R ∧ U ⊆ P ∧ V ⊆ R

private theorem allows_mono (U V : Set X) : Monotone (Allows U V) := by
  rintro D E h ⟨P, R, hc, hP, hR⟩
  exact ⟨P, R, { hc with cover := (compl_subset_compl.mpr h).trans hc.cover }, hP, hR⟩

private theorem noCut (hf : ∀ F ⊆ A, I.small F → IsPreconnected Fᶜ)
    {D P R : Set X} (hDA : D ⊆ A) (hd : I.small D) (hc : Cut D P R)
    (hp : P.Nonempty) (hr : R.Nonempty) : False := by
  have he : (P ∪ R)ᶜ ⊆ D := compl_subset_comm.mp hc.cover
  have ht := hf _ (he.trans hDA) (I.lower he hd)
  rw [compl_compl] at ht
  obtain ⟨x, hx⟩ := hp
  obtain ⟨y, hy⟩ := hr
  obtain ⟨z, _, hz, hz'⟩ := ht P R hc.left hc.right Subset.rfl
    ⟨x, Or.inl hx, hx⟩ ⟨y, Or.inr hy, hy⟩
  exact disjoint_left.mp hc.disj hz hz'

private def Stable (I : Ideal X) (B U V : Set X) : Prop :=
  Allows U V B → ∃ F ⊆ B, F.Finite ∧ ∀ E ⊆ B, ¬I.small E → Allows U V (F ∪ E)

/-- Cuts with almost disjoint deletions that obey the same two prescriptions must
disagree somewhere, or their union would give a cut after finite deletion. -/
private theorem discrepancy (hf : ∀ F ⊆ A, I.small F → IsPreconnected Fᶜ)
    {B U V : Set X} (hBA : B ⊆ A) (hi : ¬I.small B) (hs : Stable I B U V) (ha : Allows U V B)
    (hu : U.Nonempty) (hv : V.Nonempty) :
    ∃ H K, Cut B H K ∧ H.Nonempty ∧ U ∪ V ⊆ K := by
  obtain ⟨F, hF, hfin, h⟩ := hs ha
  obtain ⟨E, hE, G, hG, hei, hgi, hd⟩ := I.split hi
  obtain ⟨P, R, hpr, hup, hvr⟩ := h E hE hei
  obtain ⟨Q, S, hqs, huq, hvs⟩ := h G hG hgi
  have h₁ := hpr.cover
  have h₂ := hqs.cover
  have h₃ := disjoint_left.mp hpr.disj
  have h₄ := disjoint_left.mp hqs.disj
  have h₅ := disjoint_left.mp hd
  refine ⟨P ∩ S ∪ R ∩ Q, P ∩ Q ∪ R ∩ S,
    ⟨(hpr.left.inter hqs.right).union (hpr.right.inter hqs.left),
     (hpr.left.inter hqs.left).union (hpr.right.inter hqs.right),
     disjoint_left.mpr (by grind), by
       intro x hx
       have hP := h₁ (show x ∈ (F ∪ E)ᶜ from fun h ↦ hx (union_subset hF hE h))
       have hQ := h₂ (show x ∈ (F ∪ G)ᶜ from fun h ↦ hx (union_subset hF hG h))
       exact hP.elim (fun p ↦ hQ.elim (fun q ↦ .inr (.inl ⟨p, q⟩))
         (fun s ↦ .inl (.inl ⟨p, s⟩))) (fun r ↦ hQ.elim (fun q ↦ .inl (.inr ⟨r, q⟩))
         (fun s ↦ .inr (.inr ⟨r, s⟩)))⟩, ?_, union_subset_union (subset_inter hup huq)
           (subset_inter hvr hvs)⟩
  by_contra hn
  rw [Set.not_nonempty_iff_eq_empty] at hn
  exact noCut hf (hF.trans hBA) (I.finite hfin) (P := P ∪ Q) (R := R ∪ S)
    ⟨hpr.left.union hqs.left, hpr.right.union hqs.right,
      disjoint_left.mpr (by
        rintro x (p | q) (r | s)
        · exact h₃ p r
        · exact (show x ∈ (∅ : Set X) from hn ▸ (show x ∈ P ∩ S ∪ R ∩ Q from
            Or.inl ⟨p, s⟩)).elim
        · exact (show x ∈ (∅ : Set X) from hn ▸ (show x ∈ P ∩ S ∪ R ∩ Q from
            Or.inr ⟨r, q⟩)).elim
        · exact h₄ q s), by
          intro x hx
          by_cases hxe : x ∈ E
          · exact (h₂ (show x ∈ (F ∪ G)ᶜ from not_or.mpr ⟨hx, h₅ hxe⟩)).elim
              (fun q ↦ .inl (.inr q)) (fun s ↦ .inr (.inr s))
          · exact (h₁ (show x ∈ (F ∪ E)ᶜ from not_or.mpr ⟨hx, hxe⟩)).elim
              (fun p ↦ .inl (.inl p)) (fun r ↦ .inr (.inl r))⟩
    (hu.mono (hup.trans subset_union_left)) (hv.mono (hvr.trans subset_union_left))

private def Covered (B W : Set X) (x : X) : Prop :=
  ∃ H K, Cut B H K ∧ x ∈ H ∧ W ⊆ K

private theorem small_uncovered (hf : ∀ F ⊆ A, I.small F → IsPreconnected Fᶜ)
    {B O W : Set X} (hBA : B ⊆ A) (hs : Stable I B O W) (ha : Allows O W B)
    (ho : O.Nonempty) (hw : W.Nonempty) :
    I.small {x ∈ B | ¬ Covered B W x} := by
  by_contra hi
  obtain ⟨F, hF, hfin, h⟩ := hs ha
  obtain ⟨E, hE, G, hG, hei, hgi, hd⟩ := I.split hi
  have hEB : E ⊆ B := fun x hx ↦ (hE hx).1
  have hGB : G ⊆ B := fun x hx ↦ (hG hx).1
  obtain ⟨P, R, hpr, hop, hwr⟩ := h E hEB hei
  obtain ⟨Q, S, hqs, hoq, hws⟩ := h G hGB hgi
  have heq : Disjoint E Q := disjoint_left.mpr fun x hx hq ↦
    (hE hx).2 ⟨Q, S, { hqs with cover := (compl_subset_compl.mpr
      (union_subset hF hGB)).trans hqs.cover }, hq, hws⟩
  have hgp : Disjoint G P := disjoint_left.mpr fun x hx hp ↦
    (hG hx).2 ⟨P, R, { hpr with cover := (compl_subset_compl.mpr
      (union_subset hF hEB)).trans hpr.cover }, hp, hwr⟩
  have h₁ := hpr.cover
  have h₂ := hqs.cover
  have h₃ := disjoint_left.mp hpr.disj
  have h₄ := disjoint_left.mp hqs.disj
  have h₅ := disjoint_left.mp hd
  have h₆ := disjoint_left.mp heq
  have h₇ := disjoint_left.mp hgp
  exact noCut hf (hF.trans hBA) (I.finite hfin) (P := P ∩ Q) (R := R ∪ S)
    ⟨hpr.left.inter hqs.left, hpr.right.union hqs.right,
      disjoint_left.mpr (by grind), by
        intro x hx
        by_cases hr : x ∈ R
        · exact .inr (.inl hr)
        by_cases hs : x ∈ S
        · exact .inr (.inr hs)
        have hxe : x ∉ E := fun he ↦ h₆ he
          ((h₂ (show x ∈ (F ∪ G)ᶜ from not_or.mpr ⟨hx, h₅ he⟩)).resolve_right hs)
        have hp := (h₁ (show x ∈ (F ∪ E)ᶜ from not_or.mpr ⟨hx, hxe⟩)).resolve_right hr
        have hxg : x ∉ G := fun hg ↦ h₇ hg hp
        exact .inl ⟨hp, (h₂ (show x ∈ (F ∪ G)ᶜ from
          not_or.mpr ⟨hx, hxg⟩)).resolve_right hs⟩⟩
    (ho.mono (subset_inter hop hoq)) (hw.mono (hwr.trans subset_union_left))

private theorem patch (hf : ∀ F ⊆ A, I.small F → IsPreconnected Fᶜ)
    {B P R : Set X} (hBA : B ⊆ A) (hb : B.Countable) (hc : Cut B P R) (hr : R.Nonempty)
    {W : ℕ → Set X} (hw : ∀ n, IsOpen (W n)) (hm : Monotone W)
    (hp : P ⊆ ⋃ n, W n) (ha : (P ∩ W 0).Nonempty)
    (hbad : ∀ n, I.small {x ∈ B | ¬ Covered B (W n) x}) : False := by
  classical
  let bad (n : ℕ) := {x ∈ B | ¬ Covered B (W n) x}
  obtain ⟨J, hj, hmod⟩ := I.bound bad hbad
  let F := B ∩ (bad 0 ∪ J)
  have hfa : F ⊆ A := inter_subset_left.trans hBA
  have hsmallF : I.small F := I.lower inter_subset_right (I.union (hbad 0) hj)
  let D := B \ F
  have hd : D.Countable := hb.mono sdiff_subset
  let := hd.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat D
  let k (d : D) := Nat.findGreatest (fun n ↦ Covered B (W n) d.val) (e d)
  have hcov (d : D) : Covered B (W (k d)) d.val :=
    Nat.findGreatest_spec (P := fun n ↦ Covered B (W n) d.val) (Nat.zero_le (e d)) (by
      by_contra hn
      exact d.property.2 ⟨d.property.1, Or.inl ⟨d.property.1, hn⟩⟩)
  have hfin (m : ℕ) : {d : D | k d < m}.Finite := by
    have h₁ := (Set.finite_Iio m).preimage he.injOn
    have h₂ := (hmod m).preimage (Subtype.val_injective (p := fun x ↦ x ∈ D)).injOn
    apply (h₁.union h₂).subset
    intro d hlt
    rcases lt_or_ge (e d) m with h | h
    · exact Or.inl h
    · exact Or.inr ⟨⟨d.property.1, fun hv ↦ not_lt.mpr (Nat.le_findGreatest h hv) hlt⟩,
        fun h ↦ d.property.2 ⟨d.property.1, Or.inr h⟩⟩
  unfold Covered at hcov
  choose H K c hH hK using hcov
  have hopen : IsOpen (P ∩ ⋂ d, K d) := by
    apply isOpen_iff_mem_nhds.mpr
    rintro x ⟨hx, hxK⟩
    obtain ⟨m, hxm⟩ := mem_iUnion.mp (hp hx)
    have hsmall : (⋂ d ∈ {d : D | k d < m}, K d) ∈ 𝓝 x :=
      (biInter_mem (hfin m)).mpr fun d _ ↦ (c d).right.mem_nhds (mem_iInter.mp hxK d)
    refine Filter.mem_of_superset
      (inter_mem (hc.left.mem_nhds hx) (inter_mem ((hw m).mem_nhds hxm) hsmall)) ?_
    rintro y ⟨hy, hym, hyk⟩
    refine ⟨hy, mem_iInter.mpr fun d ↦ ?_⟩
    rcases lt_or_ge (k d) m with h | h
    · exact mem_iInter₂.mp hyk d h
    · exact hK d (hm h hym)
  refine noCut hf (D := F) (P := P ∩ ⋂ d, K d) (R := R ∪ ⋃ d, H d) hfa hsmallF
    ⟨hopen, hc.right.union (isOpen_iUnion fun d ↦ (c d).left), ?_, ?_⟩
    (ha.mono (inter_subset_inter_right _ (subset_iInter fun d ↦
      (hm (Nat.zero_le _)).trans (hK d)))) (hr.mono subset_union_left)
  · apply disjoint_left.mpr
    rintro x ⟨hx, h⟩ (r | u)
    · exact disjoint_left.mp hc.disj hx r
    obtain ⟨d, hd⟩ := mem_iUnion.mp u
    exact disjoint_left.mp (c d).disj hd (mem_iInter.mp h d)
  · intro x hx
    by_cases h : x ∈ ⋃ d, H d
    · exact Or.inr (Or.inr h)
    have hxb : x ∈ Bᶜ := fun h' ↦ h (mem_iUnion.mpr ⟨⟨x, h', hx⟩, hH _⟩)
    rcases hc.cover hxb with p | r
    · exact Or.inl ⟨p, mem_iInter.mpr fun d ↦
        ((c d).cover hxb).resolve_left (fun h' ↦ h (mem_iUnion.mpr ⟨d, h'⟩))⟩
    · exact Or.inr (Or.inl r)

private theorem finiteUnionBasis [SecondCountableTopology X] :
    ∃ b : Set (Set X), b.Countable ∧ b.Nonempty ∧
      (∀ U ∈ b, IsOpen U) ∧ (∀ U ∈ b, ∀ V ∈ b, U ∪ V ∈ b) ∧
      ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ V ∈ b, x ∈ V ∧ V ⊆ U := by
  classical
  obtain ⟨b, hbc, _, hb⟩ := exists_countable_basis X
  let := hbc.to_subtype
  let f (s : Finset b) := ⋃ i ∈ s, (i : Set X)
  refine ⟨range f, countable_range _, range_nonempty _, ?_, ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩
    exact isOpen_biUnion fun i _ ↦ hb.isOpen i.property
  · rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩
    refine ⟨s ∪ t, ?_⟩
    ext x
    simp only [f, mem_iUnion, Finset.mem_union, mem_union]
    grind
  · intro U hu x hx
    obtain ⟨V, hv, hxv, hvu⟩ := hb.exists_subset_of_mem_open hx hu
    exact ⟨V, ⟨{⟨V, hv⟩}, by simp only [f, Finset.mem_singleton, iUnion_iUnion_eq_left]⟩, hxv, hvu⟩

private theorem exhaustion {b : Set (Set X)} (hbc : b.Countable)
    (hu : ∀ U ∈ b, ∀ V ∈ b, U ∪ V ∈ b)
    (hb : ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ V ∈ b, x ∈ V ∧ V ⊆ U)
    {P : Set X} (ho : IsOpen P) (hp : P.Nonempty) :
    ∃ U : ℕ → Set X, Monotone U ∧ P ⊆ ⋃ n, U n ∧
      ∀ n, U n ∈ b ∧ (U n).Nonempty ∧ U n ⊆ P := by
  let S := {V ∈ b | V.Nonempty ∧ V ⊆ P}
  have hs : S.Countable := hbc.mono fun _ h ↦ h.1
  obtain ⟨x, hx⟩ := hp
  obtain ⟨V, hv, hxv, hvp⟩ := hb P ho x hx
  obtain ⟨v, h⟩ := hs.exists_eq_range ⟨V, hv, ⟨x, hxv⟩, hvp⟩
  have hv' (n : ℕ) : v n ∈ S := h.symm ▸ mem_range_self n
  let U (n : ℕ) := ⋃ i ≤ n, v i
  refine ⟨U, fun i j hij ↦ iUnion₂_mono' fun k hk ↦ ⟨k, hk.trans hij, Subset.rfl⟩, ?_, ?_⟩
  · intro y hy
    obtain ⟨W, hw, hyw, hwp⟩ := hb P ho y hy
    obtain ⟨n, rfl⟩ := show W ∈ range v from h ▸ (show W ∈ S from ⟨hw, ⟨y, hyw⟩, hwp⟩)
    exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨n, le_rfl, hyw⟩⟩
  · intro n
    refine ⟨?_, (hv' n).2.1.mono (subset_iUnion₂ (s := fun i (_ : i ≤ n) ↦ v i) n le_rfl),
      iUnion₂_subset fun i _ ↦ (hv' i).2.2⟩
    induction n with
    | zero => simpa only [nonpos_iff_eq_zero, iUnion_iUnion_eq_left, U] using (hv' 0).1
    | succ n ih =>
      rw [show U (n + 1) = U n ∪ v (n + 1) by
        ext y
        simp only [U, mem_iUnion, mem_union]
        grind]
      exact hu _ ih _ (hv' _).1

/-- A positive deletion preserving connectedness exists inside any positive
target if every small deletion inside the target preserves connectedness. -/
theorem exists_preconnected [SecondCountableTopology X] [CompletelyNormalSpace X]
    (I : Ideal X) {A : Set X} (hf : ∀ F ⊆ A, I.small F → IsPreconnected Fᶜ)
    (hA : ¬I.small A) :
    ∃ B ⊆ A, B.Countable ∧ ¬I.small B ∧ IsPreconnected Bᶜ := by
  obtain ⟨b, hbc, hbn, ho, hu, hb⟩ := finiteUnionBasis (X := X)
  let := hbc.to_subtype
  let := hbn.to_subtype
  obtain ⟨B, hBA, hB, hi, h⟩ := I.stable
    (fun i : b × b ↦ Allows i.1 i.2) (fun i ↦ allows_mono _ _) hA
  refine ⟨B, hBA, hB, hi, isPreconnected_of_forall_closedSeparator_inter_nonempty ?_⟩
  rintro S ⟨_, P, R, hp, hr, hd, hpn, hrn, he⟩
  by_contra hn
  have hc : Cut B P R := ⟨hp, hr, hd, by
    rw [he]
    exact fun x hx hxs ↦ hn ⟨x, hx, hxs⟩⟩
  obtain ⟨U, hm, hs, hU⟩ := exhaustion hbc hu hb hp hpn
  obtain ⟨x, hx⟩ := id hrn
  obtain ⟨V, hv, hxv, hvr⟩ := hb R hr x hx
  let W (n : ℕ) := U n ∪ V
  refine patch hf hBA hB hc ⟨x, hx⟩ (W := W) (fun n ↦ (ho _ (hU n).1).union (ho _ hv))
    (fun i j hij ↦ union_subset_union (hm hij) Subset.rfl)
    (hs.trans (iUnion_mono fun _ ↦ subset_union_left))
    ((hU 0).2.1.mono (subset_inter (hU 0).2.2 subset_union_left)) ?_
  intro n
  obtain ⟨H, K, c, ⟨y, hy⟩, hk⟩ := discrepancy hf hBA hi (U := U n) (V := V)
    (h (⟨_, (hU n).1⟩, ⟨V, hv⟩)) ⟨P, R, hc, (hU n).2.2, hvr⟩ (hU n).2.1 ⟨x, hxv⟩
  obtain ⟨O, ho', hyo, hoH⟩ := hb H c.left y hy
  exact small_uncovered hf hBA (O := O) (h (⟨O, ho'⟩, ⟨_, hu _ (hU n).1 _ hv⟩))
    ⟨H, K, c, hoH, hk⟩ ⟨y, hyo⟩ ((hU n).2.1.mono subset_union_left)

end Ideal

end TopologyByExample.WeightedRemoval
