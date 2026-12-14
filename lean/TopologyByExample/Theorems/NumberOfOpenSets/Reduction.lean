/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.NumberOfOpenSets.Splitting
public import TopologyByExample.Theorems.NumberOfOpenSets.Fibers
public import TopologyByExample.Theorems.NumberOfOpenSets.Products

/-!
# Reducing the count of open sets to powers of the weight

The local decomposition of open sets in Shelah, Sh:233, §2.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Cardinal Set Function TopologicalSpace
open TopologyByExample.Cardinals
namespace TopologyByExample.ShelahReduction

variable {X : Type} [TopologicalSpace X]

/-- Count a family of sets by its realized cardinalities and a listing at each cardinality.
The uniform bound on the powers only needs to cover sizes actually occurring. -/
theorem family_bound {E K : Type} (sets : E → Set K) (hinj : Injective sets) {w H : Cardinal}
    (hw : ℵ₀ ≤ w) (hk : #K ≤ w) (hwH : w ≤ H)
    (hpower : ∀ e, w ^ #(sets e) ≤ H) : #E ≤ H := by
  classical
  let W := (Order.succ w.ord).ToType
  have hW : #W = w := by simp [W,Order.succ_eq_add_one,add_one_eq hw]
  let key (e : E) : W := Ordinal.ToType.mk ⟨(#(sets e)).ord,
    Order.lt_succ_of_le (ord_le_ord.mpr ((mk_set_le _).trans hk))⟩
  let R := range key
  let rep (r : R) : E := r.property.choose
  have hrep (r : R) : key (rep r) = r.val := r.property.choose_spec
  let idx (e : E) : R := ⟨key e,mem_range_self e⟩
  have heq (e : E) : #(sets (rep (idx e))) = #(sets e) := by
    have he := Ordinal.ToType.mk.injective (hrep (idx e))
    exact Cardinal.ord_inj.mp (congrArg Subtype.val he)
  let eqv (e : E) : sets (rep (idx e)) ≃ sets e := (Cardinal.eq.mp (heq e)).some
  let tag (e : E) : Σ r : R, sets (rep r) → K :=
    ⟨idx e,fun i => (eqv e i).val⟩
  have hdecode (e : E) : range (tag e).2 = sets e := by
    ext i
    constructor
    · rintro ⟨j,rfl⟩; exact (eqv e j).property
    · intro hi
      exact ⟨(eqv e).symm ⟨i,hi⟩,congrArg Subtype.val ((eqv e).apply_symm_apply _)⟩
  have ht : Injective tag := by
    intro a b he
    apply hinj
    rw [← hdecode a,← hdecode b]
    exact congrArg (fun t : Σ r : R, sets (rep r) → K => range t.2) he
  calc
    _ ≤ _ := mk_le_of_injective ht
    _ = _ := mk_sigma _
    _ ≤ _ := sum_le_sum _ (fun _ : R => H) fun r => by
      simp only [mk_arrow,lift_id]
      exact (power_le_power_right hk).trans (hpower (rep r))
    _ = #R * H := by simp
    _ ≤ H * H := by gcongr; exact (mk_set_le _).trans (hW.le.trans hwH)
    _ = _ := mul_eq_self (hw.trans hwH)

/-- Supremum of the powers of the weight indexed by cardinalities of discrete subspaces. -/
noncomputable def discretePowers (X : Type) [TopologicalSpace X] :=
  ⨆ D : {s : Set X // IsDiscrete s}, (weight X) ^ #D.val

/-- The weight is at most the supremum of its powers over discrete subspaces. -/
theorem weight_le_discretePowers [Nonempty X] : weight X ≤ discretePowers X := by
  let x : X := Classical.choice inferInstance
  let D : {s : Set X // IsDiscrete s} := ⟨{x},isDiscrete_iff_discreteTopology.mpr inferInstance⟩
  apply le_ciSup_of_le bddAbove_of_small D
  simp [D]

theorem adapt_basis {κ : Cardinal} :
    ∃ B : Set (ShelahOpenFibers.O X), #B ≤ weight X ∧
        ShelahOpenFibers.RefinesOff B (ShelahOpenCount.largePoints (X := X) κ) ∧
      ∀ b ∈ B, #(ShelahOpenCount.inside b) ≤ κ := by
  obtain ⟨base,hbase,hcard⟩ := exists_basis_mk_le_weight X
  let B := {b : ShelahOpenFibers.O X | b.val ∈ base ∧ #(ShelahOpenCount.inside b) ≤ κ}
  have hbcard : #B ≤ weight X := by
    let forget (b : B) : base := ⟨b.val.val,b.property.1⟩
    exact (mk_le_of_injective (f := forget) fun _ _ he =>
      Subtype.ext (Subtype.ext (congrArg (fun t : base => t.val) he))).trans hcard
  refine ⟨B,hbcard,?_,fun _ h => h.2⟩
  intro u x hx hu
  change ¬ ∀ v : ShelahOpenCount.O X, x ∈ v.val → κ ≤ #(ShelahOpenCount.inside v) at hx
  push Not at hx
  obtain ⟨v,hv,hc⟩ := hx
  obtain ⟨w,hw,hwx,hsub⟩ := hbase.exists_subset_of_mem_open
      (show x ∈ u.val ∩ v.val from ⟨hu,hv⟩) (u.property.inter v.property)
  let a : ShelahOpenFibers.O X := ⟨w,hbase.isOpen hw⟩
  exact ⟨a,⟨hw,(ShelahOpenCount.inside_mono (u := a) (v := v)
      (hsub.trans inter_subset_right)).trans hc.le⟩,
    hwx,hsub.trans inter_subset_left⟩

theorem admissible_bound [Nonempty X] {B : Set (ShelahOpenFibers.O X)} (hc : #B ≤ weight X) :
    #(ShelahOpenFibers.admissible B) ≤ discretePowers X := by
  let sub (T : ShelahOpenFibers.admissible B) : Set B := {b | b.val ∈ T.val}
  have hsub (T : ShelahOpenFibers.admissible B) : #(sub T) = #T.val := by
    have ht := T.property.choose_spec.1.1
    exact mk_congr { toFun := fun i => ⟨i.val.val,i.property⟩
                     invFun := fun i => ⟨⟨i.val,ht i.property⟩,i.property⟩
                     left_inv := fun _ => rfl
                     right_inv := fun _ => rfl }
  have inj : Injective sub := by
    intro a b he
    apply Subtype.ext
    ext x
    by_cases hx : x ∈ B
    · exact Eq.to_iff (congrArg (fun t : Set B => (⟨x,hx⟩ : B) ∈ t) he)
    · exact iff_of_false (fun ha => hx (a.property.choose_spec.1.1 ha))
                         (fun hb => hx (b.property.choose_spec.1.1 hb))
  apply family_bound sub inj (aleph0_le_weight _) hc weight_le_discretePowers
  intro T
  obtain ⟨f,hi,hd⟩ := ShelahOpenFibers.good_discrete T.property.choose_spec.1
  rw [hsub,← mk_range_eq f hi]
  exact le_ciSup bddAbove_of_small (⟨range f,hd⟩ : {s : Set X // IsDiscrete s})

theorem weight_power_admissible {B : Set (ShelahOpenFibers.O X)}
    (T : ShelahOpenFibers.admissible B) :
    (weight X) ^ #T.val ≤ discretePowers X := by
  obtain ⟨f,hi,hd⟩ := ShelahOpenFibers.good_discrete T.property.choose_spec.1
  rw [← mk_range_eq f hi]
  exact le_ciSup bddAbove_of_small (⟨range f,hd⟩ : {s : Set X // IsDiscrete s})

/-- The compact open-set count equation follows once countable sequences of the
weight powers indexed by discrete-subspace sizes stay below the open-set count. -/
theorem of_discrete_powers (X : Type) [TopologicalSpace X] [T2Space X] [CompactSpace X] [Infinite X]
    (hyp : (discretePowers X) ^ ℵ₀ ≤ #{U : Set X | IsOpen U}) :
    (#{U : Set X | IsOpen U}) ^ ℵ₀ = #{U : Set X | IsOpen U} := by
  classical
  apply le_antisymm _ (self_le_power _ one_le_aleph0)
  by_contra! hbad
  let M := #{U : Set X | IsOpen U}
  obtain ⟨A,ha,hm,hb,hs⟩ := ShelahOpenCount.critical_sequence
      (ShelahOpenCount.continuum_bound X) hbad
  have : ∀ n, Nonempty (A n) := ha
  let L := ⨆ n, #(A n)
  have ltL {v : Cardinal} (hv : v ^ ℵ₀ ≤ M) : v < L := by
    by_contra! h
    exact hs.not_ge ((power_le_power_right h).trans hv)
  have hLM : L ≤ M := ciSup_le fun n => (self_le_power _ one_le_aleph0).trans (hb n).2
  obtain ⟨n,hfinite⟩ := ShelahOpenCount.finite_locus_at_some_stage A hm hs
  let κ := #(A n)
  let P := ShelahOpenCount.largePoints (X := X) κ
  have : Finite P := hfinite.to_subtype
  let b := max κ (discretePowers X)
  have hωκ : ℵ₀ ≤ κ := (hb n).1
  have hκM : κ ^ ℵ₀ ≤ M := (hb n).2
  have hbL : b < L := max_lt (ltL hκM) (ltL hyp)
  have hωL : ℵ₀ < L := (hωκ.trans (le_max_left ..)).trans_lt hbL
  have hωM := hωL.le.trans hLM
  obtain ⟨B,hB,hbase,hsmall⟩ := adapt_basis (X := X) (κ := κ)
  let Adm := ShelahOpenFibers.admissible B
  let piece (T : Adm) (v : T.val) := ShelahOpenFibers.Piece T.val v
  let Q (T : Adm) := #(∀ v : T.val, piece T v)
  have hnon (T : Adm) (v : T.val) : Nonempty (piece T v) :=
    ⟨ShelahOpenFibers.traces _ _ ⟨T.property.choose,T.property.choose_spec⟩ v⟩
  have hpart (T : Adm) (v : T.val) : #(piece T v) ≤ κ := by
    let enc (a : piece T v) : ShelahOpenCount.inside v.val := ⟨a.val,a.property.1⟩
    exact (mk_le_of_injective (f := enc) (fun _ _ h => Subtype.ext
      (congrArg (fun q : ShelahOpenCount.inside v.val => q.val) h))).trans
      (hsmall _ (T.property.choose_spec.1.1 v.property))
  have hQ (T : Adm) : Q T ≤ M := (mk_pi _).le.trans (ShelahOpenFibers.piece_product_le_open B T)
  have hQL (T : Adm) : Q T < L := ltL (ShelahProducts.pack_product_power (piece T) hωM (hnon T)
    (fun v => (power_le_power_right (hpart T v)).trans hκM) (hQ T))
  let V := {v : Cardinal.{0} | b < v ∧ ∃ T : Adm, Q T = v}
  have hVfinite : V.Finite := by
    apply (ShelahProducts.finitely_many_powers b).subset
    rintro v ⟨hv,T,rfl⟩
    obtain ⟨d,hd,hdT,he⟩ := ShelahProducts.product_is_power (piece T) (hωκ.trans (le_max_left ..))
      (hnon T) (fun v => (hpart T v).trans (le_max_left ..)) hv
    have h2 : 2 ^ #T.val ≤ b := (power_le_power_right
        ((natCast_lt_aleph0 (n := 2)).le.trans (aleph0_le_weight X))).trans
      ((weight_power_admissible T).trans (le_max_right ..))
    exact ⟨d,hd,(power_le_power_left two_ne_zero hdT).trans h2,hv,he⟩
  let F := hVfinite.toFinset
  let U := max b (F.sup id)
  have hUL : U < L := max_lt hbL ((Finset.sup_lt_iff (bot_le.trans_lt hωL)).mpr fun v hv => by
    obtain ⟨_,T,rfl⟩ : v ∈ V := hVfinite.mem_toFinset.mp hv
    exact hQL T)
  have hQU (T : Adm) : Q T ≤ U := by
    by_cases h : Q T ≤ b
    · exact h.trans (le_max_left ..)
    · exact (Finset.le_sup (s := F) (f := id) (show Q T ∈ F from
        hVfinite.mem_toFinset.mpr ⟨lt_of_not_ge h,T,rfl⟩)).trans (le_max_right ..)
  have hAL : #Adm < L := (admissible_bound hB).trans_lt (ltL hyp)
  have hP : #(Set P) ≤ ℵ₀ := mk_le_aleph0
  have hup : M ≤ #Adm * (#(Set P) * U) := by
    calc M ≤ _ := ShelahOpenFibers.count_le_partial_sum B P hbase
         _ ≤ _ := sum_le_sum _ (fun _ : Adm => #(Set P) * U) fun T => by
           apply mul_le_mul le_rfl _ zero_le zero_le
           exact (mk_pi _).symm.le.trans (hQU T)
         _ = _ := by simp
  exact (mul_lt_of_lt hωL.le hAL (mul_lt_of_lt hωL.le (hP.trans_lt hωL) hUL)).not_ge (hLM.trans hup)

end TopologyByExample.ShelahReduction
