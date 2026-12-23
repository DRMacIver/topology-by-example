/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Ground
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.PartitionTight.Strings
import TopologyByExample.Forcing.PartitionTight.Switch
import TopologyByExample.Forcing.TreePoset.Promise
import TopologyByExample.Forcing.Internal.Selector
import all TopologyByExample.Forcing.Examples.CichonCohen

/-!
# From lines to a partition

Let `C` give a family of pairwise disjoint closed sets, and suppose that in some transitive model
every positive tree meets a line which covers. Then the family is a partition of the Cantor space of
the model. Indeed, for a point outside all members of the family, the nodes whose strings are
initial segments of the point form a positive tree, and if this tree meets a line, then the point
avoids almost all sets on the line within the bounds.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PartitionForcing Encodable

variable {W : Set ZFSet.{u}} [TransitiveModel W] {C Ω : ZFSet.{u}} {ℓ : Line.{u}} {x : ℕ → Bool}

/-- The nodes whose labels contain only initial segments of the point, and at least one. -/
def nodesOf (x : ℕ → Bool) : Set Node :=
  {w | ∀ l ∈ w, (∃ s, s ∈ strs l) ∧ ∀ s ∈ strs l, ∃ t : Str, encode t = s ∧
    ∀ (i : ℕ) (b : Bool), t[i]? = some b → (b = true ↔ i ∈ {i | x i = true})}

/-- Initial segments in terms of the set of ones. -/
private theorem eq_seg_of_bits {t : Str}
    (h : ∀ (i : ℕ) (b : Bool), t[i]? = some b → (b = true ↔ i ∈ {i | x i = true})) :
    t = seg x t.length := by
  refine List.ext_getElem? fun i ↦ ?_
  by_cases hi : i < t.length
  · have h' := h i _ (List.getElem?_eq_getElem hi)
    have h2 : t[i] = x i := Bool.eq_iff_iff.mpr h'
    rw [List.getElem?_eq_getElem hi, h2]
    simp [seg, hi]
  · rw [List.getElem?_eq_none (by omega), List.getElem?_eq_none (by simpa using hi)]

/-- The set of nodes of a point in the model belongs to the model. -/
theorem ar_nodesOf (hx : {i | x i = true} ∈ reals W) : Ar (reals W) (· ∈ nodesOf x) := by
  have hA := arithClosed_reals (V := W)
  have hX : Ar (reals W) (fun i : ℕ ↦ i ∈ {i | x i = true}) := by unfold Ar; simpa using hx
  obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ → Prop, Ar (reals W) Q ∧ ∀ i, i ∈ {i | x i = true} ↔ Q i :=
    ⟨_, hX, fun _ ↦ Iff.rfl⟩
  have : Ar (reals W) fun w : Node ↦ ∀ l : ℕ, l ∈ w → (∃ s : ℕ, s ∈ strs l) ∧
      ∀ s : ℕ, s ∈ strs l → ∃ t : Str, encode t = s ∧
        ∀ (i : ℕ) (b : Bool), t[i]? = some b →
          ((b = true → Q i) ∧ (Q i → b = true)) := by
    arith hA [hQ, primrec_strs]
  refine this.of_iff fun w ↦ forall₂_congr fun l _ ↦ and_congr_right fun _ ↦
    forall₂_congr fun s _ ↦ exists_congr fun t ↦ and_congr_right fun _ ↦
      forall₃_congr fun i b _ ↦ ?_
  rw [hQ' i]
  exact iff_def.symm

/-- The strings of a label are bounded by the label. -/
private theorem le_of_mem_strs {s l : ℕ} (h : s ∈ strs l) : s ≤ l := by
  have hle (L : List ℕ) : ∀ s ∈ L, s ≤ encode L := by
    induction L with
    | nil => simp
    | cons a L ih =>
      intro s hs
      rw [encode_list_cons]
      rcases List.mem_cons.mp hs with rfl | hs
      · exact (Nat.left_le_pair s _).trans (Nat.le_succ _)
      · exact ((ih s hs).trans (Nat.right_le_pair _ _)).trans (Nat.le_succ _)
  have he : encode (strs l) = l.unpair.2.unpair.1 := by
    have := Denumerable.decode_eq_ofNat (List ℕ) l.unpair.2.unpair.1
    rw [strs, this, Option.getD_some]
    exact Denumerable.encode_ofNat _
  exact ((hle _ s h).trans he.le).trans
    ((Nat.unpair_left_le _).trans (Nat.unpair_right_le _))

/-- The nodes of a point outside all members of the family form a positive tree. -/
theorem positive_nodesOf (hx : ∀ b ∈ Ω, ¬ InBody (sec C b) x) :
    Positive C Ω (nodesOf x) [] := by
  refine ⟨fun _ h ↦ absurd h (by simp), fun w l _ h l' hl' ↦ h l' (by simp [hl']),
    fun w hw _ b hb m ↦ ?_⟩
  obtain ⟨k, hk⟩ := not_forall.mp (hx b hb)
  refine ⟨label m [encode (seg x k)] 0, ⟨by simp, fun s hs ↦ ?_⟩, fun l hl ↦ ?_⟩
  · rw [strs_label, List.mem_singleton] at hs
    exact hs ▸ hk
  · rcases List.mem_append.mp hl with hl | hl
    · exact hw l hl
    · obtain rfl := List.mem_singleton.mp hl
      rw [strs_label]
      refine ⟨⟨_, List.mem_singleton.mpr rfl⟩, fun s hs ↦ ⟨seg x k, (List.mem_singleton.mp hs).symm,
        fun i b h ↦ ?_⟩⟩
      have hi : i < k := by simpa using (List.getElem?_eq_some_iff.mp h).1
      simp only [seg, List.getElem?_map, List.getElem?_range hi, Option.map_some] at h
      rw [← Option.some.inj h]
      rfl

/-- If the tree of a point meets a covering line, then the point is covered. -/
theorem Meets.covered (hℓ : ℓ.Covers C Ω) {w₀ : Node} (h : Meets C ℓ (nodesOf x) w₀) :
    ∃ b ∈ Ω, InBody (sec C b) x := by
  refine hℓ x w₀.length fun j hj ↦ ?_
  obtain ⟨w, hw, -, hl, hon⟩ := h (j + 1)
  have hlt : j < w.length := hl
  obtain ⟨hgood, hle⟩ := hon j _ hj (List.getElem?_eq_getElem hlt)
  obtain ⟨⟨s, hs⟩, h'⟩ := hw _ (List.getElem_mem hlt)
  obtain ⟨t, rfl, ht⟩ := h' s hs
  have ht := eq_seg_of_bits ht
  refine ⟨t.length, ?_, ?_⟩
  · rw [← ht]
    exact (le_of_mem_strs hs).trans hle
  · rw [← ht]
    exact hgood.2 _ hs

/-- The tree with a given index as a set. -/
private def IsTreeOf (K C b T : ZFSet.{u}) : Prop :=
  ∀ t ∈ rndBinSeqs.{u}, t ∈ T ↔ ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair t n ∈ K ∧ ZFSet.pair b n ∈ C

/-- The tree with a given index in terms of lists. -/
private theorem isTreeOf_iff {K b T : ZFSet.{u}} (hK : ∀ (s : Str) (n : ℕ),
    ZFSet.pair (toSet s) (zfNat.{u} n) ∈ K ↔ encode s = n) :
    IsTreeOf K C b T ↔ ∀ s : Str, toSet s ∈ T ↔ s ∈ sec C b := by
  have key (s : Str) : (∃ n ∈ ZFSet.omega.{u}, ZFSet.pair (toSet s) n ∈ K ∧ ZFSet.pair b n ∈ C) ↔
      s ∈ sec C b := by
    constructor
    · rintro ⟨n, hn, h, hb⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain rfl := (hK s n).mp h
      exact hb
    · exact fun h ↦ ⟨_, zfNat_mem_omega _, (hK s _).mpr rfl, h⟩
  constructor
  · exact fun h s ↦ (h _ (toSet_mem s)).trans (key s)
  · intro h t ht
    obtain ⟨s, rfl⟩ := exists_toSet ht
    exact (h s).trans (key s).symm

/-- **From covering to a partition.** If each point of the Cantor space of the model belongs to a
member of the family, then the family is a partition of the Cantor space of the model into closed
sets. -/
theorem closedPartitionIn_of_covered (hC : C ∈ W) (hΩ : Ω ∈ W) (hd : IsDisjoint C Ω)
    (hΩ1 : HasInjectionIn W Ω (aleph1In W))
    (h : ∀ y : ℕ → Bool, {i | y i = true} ∈ reals W → ∃ b ∈ Ω, InBody (sec C b) y) :
    ClosedPartitionIn W := by
  have hω := omega_mem (M := W)
  have hB := rndBinSeqs_mem (M := W)
  have hR := cantorRealsIn_mem (M := W)
  have hPB := powersetIn_mem hB
  obtain ⟨K, hK, hKc⟩ := exists_coding (W := W)
  have hbody {b T x : ZFSet.{u}} {y : ℕ → Bool} (hT : IsTreeOf K C b T)
      (hy : ∀ s : Str, toSet s ⊆ x ↔ s = seg y s.length) :
      InTreeBody x T ↔ InBody (sec C b) y := by
    rw [isTreeOf_iff hKc] at hT
    constructor
    · intro h k
      exact (hT _).mp (h _ (toSet_mem _) ((hy _).mpr (by simp)))
    · intro h s hs hsx
      obtain ⟨t, rfl⟩ := exists_toSet hs
      rw [hT, (hy t).mp hsx]
      exact h _
  have htree (b : ZFSet.{u}) (hb : b ∈ Ω) : ∃ T ∈ powersetIn W rndBinSeqs, IsTreeOf K C b T := by
    have hbW := trans hΩ hb
    have hm : ZFSet.sep (fun t ↦ ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair t n ∈ K ∧ ZFSet.pair b n ∈ C)
        rndBinSeqs ∈ W := sep_mem_of_definable (by zfdef) hB
    exact ⟨_, (mem_powersetIn hB).mpr ⟨hm, ZFSet.sep_subset⟩, fun t ht ↦ by
      rw [ZFSet.mem_sep, and_iff_right ht]⟩
  have hTd : Definable2 W (IsTreeOf K C) := by unfold IsTreeOf; zfdef
  have hInd : Definable2 W InTreeBody := by unfold InTreeBody; zfdef
  let 𝒦 := ZFSet.sep (fun T ↦ (∃ b ∈ Ω, IsTreeOf K C b T) ∧ ∃ x ∈ cantorRealsIn W, InTreeBody x T)
    (powersetIn W rndBinSeqs)
  have h𝒦 : 𝒦 ∈ W := sep_mem_of_definable (by zfdef [hTd, hInd]) hPB
  have hext {b b' T T' : ZFSet.{u}} (hT : T ∈ powersetIn W rndBinSeqs)
      (hT' : T' ∈ powersetIn W rndBinSeqs) (h : IsTreeOf K C b T) (h' : IsTreeOf K C b' T')
      (he : sec C b = sec C b') : T = T' := by
    rw [isTreeOf_iff hKc] at h h'
    have hsub {T : ZFSet.{u}} (hT : T ∈ powersetIn W rndBinSeqs) := ((mem_powersetIn hB).mp hT).2
    ext t
    constructor
    · intro ht
      obtain ⟨s, rfl⟩ := exists_toSet (hsub hT ht)
      exact (h' s).mpr (he ▸ (h s).mp ht)
    · intro ht
      obtain ⟨s, rfl⟩ := exists_toSet (hsub hT' ht)
      exact (h s).mpr (he ▸ (h' s).mp ht)
  have hcov : ∀ x ∈ cantorRealsIn W, ∃ T ∈ 𝒦, InTreeBody x T := by
    intro x hx
    obtain ⟨y, hyW, hy⟩ := exists_real hx
    obtain ⟨b, hb, hby⟩ := h y hyW
    obtain ⟨T, hT, hTb⟩ := htree b hb
    have hxT := (hbody hTb hy).mpr hby
    exact ⟨T, ZFSet.mem_sep.mpr ⟨hT, ⟨b, hb, hTb⟩, x, hx, hxT⟩, hxT⟩
  refine ⟨𝒦, h𝒦, ?_, fun hc ↦ ?_, fun T hT ↦ (ZFSet.mem_sep.mp hT).2.2, fun x hx ↦ ?_⟩
  · obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable h𝒦 hΩ (P := fun T b ↦ IsTreeOf K C b T)
      (by zfdef [hTd]) fun T hT ↦ (ZFSet.mem_sep.mp hT).2.1
    refine hasInjectionIn_trans h𝒦 hΩ aleph1In_mem ⟨F, hF, hFf, fun T hT T' hT' b _ h₁ h₂ ↦ ?_⟩ hΩ1
    have hn := isFunction_of_isFunc hFf
    have h₃ := hFs T hT
    have h₄ := hFs T' hT'
    rw [apply_eq_of_mem hn h₁] at h₃
    rw [apply_eq_of_mem hn h₂] at h₄
    exact hext (ZFSet.mem_sep.mp hT).1 (ZFSet.mem_sep.mp hT').1 h₃ h₄ rfl
  · obtain ⟨x, hx, hno⟩ := baire_avoid_countable_nwd h𝒦 hc fun T hT ↦ by
      obtain ⟨hTP, ⟨b, hb, hTb⟩, -⟩ := ZFSet.mem_sep.mp hT
      rw [isTreeOf_iff hKc] at hTb
      refine ⟨((mem_powersetIn hB).mp hTP).2, fun s hs ↦ ?_⟩
      obtain ⟨σ, rfl⟩ := exists_toSet hs
      by_contra! hall
      have hin (τ : Str) (hτ : σ <+: τ) : τ ∈ sec C b :=
        (hTb τ).mp (hall _ (toSet_mem τ) (toSet_subset.mpr hτ))
      have hpt : InBody (sec C b) (point σ) := fun k ↦ by
        refine hd.closed b hb (seg (point σ) (σ.length + k)) _ (hin _ ?_)
          (seg_prefix _ (Nat.le_add_left _ _))
        have := seg_prefix (point σ) (Nat.le_add_right σ.length k)
        rwa [seg_point] at this
      obtain ⟨b', hb', he⟩ := hd.point σ
      have he' := hd.disjoint b hb b' hb' _ hpt (he ▸ inBody_pointTree.mpr rfl)
      have h1 : σ ++ [true] ∈ PointTree σ := he ▸ he' ▸ hin _ (List.prefix_append _ _)
      have h2 := h1 σ.length true (by simp)
      simp at h2
    obtain ⟨T, hT, hxT⟩ := hcov x hx
    exact hno T hT hxT
  · obtain ⟨T, hT, hxT⟩ := hcov x hx
    refine ⟨T, ⟨hT, hxT⟩, fun T' ⟨hT', hxT'⟩ ↦ ?_⟩
    obtain ⟨y, -, hy⟩ := exists_real hx
    obtain ⟨hTP, ⟨b, hb, hTb⟩, -⟩ := ZFSet.mem_sep.mp hT
    obtain ⟨hTP', ⟨b', hb', hTb'⟩, -⟩ := ZFSet.mem_sep.mp hT'
    exact hext hTP' hTP hTb' hTb (hd.disjoint b' hb' b hb y ((hbody hTb' hy).mp hxT')
      ((hbody hTb hy).mp hxT))

/-- **From lines to a partition.** If every positive tree in the model meets a covering line, then
the family is a partition of the Cantor space of the model into closed sets. -/
theorem closedPartitionIn_of_meets (hC : C ∈ W) (hΩ : Ω ∈ W) (hd : IsDisjoint C Ω)
    (hΩ1 : HasInjectionIn W Ω (aleph1In W))
    (h : ∀ S : Set Node, Ar (reals W) (· ∈ S) → Positive C Ω S [] →
      ∃ ℓ w₀, Line.Covers C Ω ℓ ∧ Meets C ℓ S w₀) : ClosedPartitionIn W := by
  refine closedPartitionIn_of_covered hC hΩ hd hΩ1 fun y hy ↦ ?_
  by_contra! hno
  obtain ⟨ℓ, w₀, hℓ, hm⟩ := h _ (ar_nodesOf hy) (positive_nodesOf hno)
  obtain ⟨b, hb, h'⟩ := hm.covered hℓ
  exact hno b hb h'

/-- There are at most `ℵ₁` indices. -/
theorem hasInjectionIn_index : HasInjectionIn W (Index W) (aleph1In W) :=
  hasInjectionIn_prod_of_bounds aleph1In_mem isCardinalIn_aleph1In
    (fun _ h ↦ isOrdinal_aleph1In.isTransitive.mem_trans h omega_mem_aleph1In) aleph1In_mem
    omega_mem (hasInjectionIn_refl aleph1In_mem)
    (hasInjectionIn_of_subset omega_mem
      fun _ h ↦ isOrdinal_aleph1In.isTransitive.mem_trans h omega_mem_aleph1In)

/-- Under the continuum hypothesis the family constructed in the ground model is a partition of the
Cantor space of the ground model. -/
theorem closedPartitionIn_of_chIn (hCH : CHIn W) : ClosedPartitionIn W := by
  obtain ⟨C, hC, B, A, e, hd, -, X, hX, h⟩ := exists_ground hCH
  refine closedPartitionIn_of_meets hC (prod_mem aleph1In_mem omega_mem) hd hasInjectionIn_index
    fun S hS hpos ↦ ?_
  have hS' : natSet.{u} (encode '' S) ∈ W := ar_iff.mp hS
  obtain ⟨θ, N, hm, hN⟩ := TreePoset.exists_model_list (V := W) [X, natSet (encode '' S)]
    fun x hx ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl
      · exact hX
      · exact hS'
  obtain ⟨-, -, -, -, -, -, ℓ, hℓ, -⟩ := h θ N hm (hN _ (by simp))
  obtain ⟨w₀, -, hw₀⟩ := hℓ.fast S
    (hN (natSet (encode '' S)) (List.mem_cons_of_mem _ (List.mem_singleton.mpr rfl))) hpos
  exact ⟨ℓ, w₀, hℓ.covers, hw₀⟩

end TopologyByExample.Forcing.PartitionTight
