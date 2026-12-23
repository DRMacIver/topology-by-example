/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Cover
import all TopologyByExample.Forcing.PartitionTight.Cover
import TopologyByExample.Forcing.PartitionTight.Strings
import TopologyByExample.Forcing.PartitionTight.Switch
import Mathlib.Topology.Separation.Hausdorff

/-!
# Fans of finite covers

Let `C` give a family of closed subsets of the Cantor space with indices in `Ω`. A fan assigns to
each level `j` a set of finite lists of strings such that

* for each member of the family and each level some list of this level has no string in the tree of
  the member, and
* for any two choices of a list for each level `j` with `3 ≤ j < n` some string extends a member of
  each of the chosen lists.

A point outside all members of the family gives a fan: take the lists with one member, an initial
segment of the point. A probability measure for which all members of the family are null sets
gives a fan as well: for the level `j` take the lists whose clopen set has measure at least
`1 - 2 ^ (-j)`. The definition of a fan is arithmetical in the fan and in `C`.

If every positive tree of a model meets a covering line, then the model has no fan. If a model has
no fan, then the family is a partition of the Cantor space of the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PartitionForcing Encodable

variable {W : Set ZFSet.{u}} [TransitiveModel W] {C Ω : ZFSet.{u}} {ℓ : Line.{u}} {T : Set ℕ}

/-- The list with a given code. -/
@[expose] def lst (c : ℕ) : List ℕ := (decode c).getD []

/-- The list with the code of a list. -/
@[simp] theorem lst_encode (l : List ℕ) : lst (encode l) = l := by simp [lst]

/-- Decoding lists is primitive recursive. -/
theorem primrec_lst : Primrec lst :=
  Primrec.option_getD.comp Primrec.decode (Primrec.const _)

/-- The entries of the node from level `3` on belong to the set `T`. -/
@[expose] def Fits (T : Set ℕ) (w : Node) : Prop :=
  ∀ j c : ℕ, 3 ≤ j → w[j]? = some c → Nat.pair j c ∈ T

/-- The string `t` extends a member of each list in the node from level `3` on. -/
@[expose] def Hits (t : Str) (w : Node) : Prop :=
  ∀ j c : ℕ, 3 ≤ j → w[j]? = some c → ∃ u : Str, encode u ∈ lst c ∧ u <+: t

/-- The set `T` is a fan for the family of closed sets. -/
structure IsFan (C Ω : ZFSet.{u}) (T : Set ℕ) : Prop where
  /-- Each member of the family is avoided by a list of each level. -/
  avoid : ∀ b ∈ Ω, ∀ j : ℕ, ∃ c, Nat.pair j c ∈ T ∧ ∀ s ∈ lst c, ZFSet.pair b (zfNat s) ∉ C
  /-- Any two choices are met by one string. -/
  meet : ∀ w w' : Node, Fits T w → Fits T w' → ∃ t, Hits t w ∧ Hits t w'

/-- The model `W` contains no fan. -/
@[expose] def NoFan (W : Set ZFSet.{u}) (C Ω : ZFSet.{u}) : Prop := ∀ T ∈ reals W, ¬ IsFan C Ω T

/-! ### The tree of a fan -/

/-- The nodes whose lists of strings belong to the fan. -/
@[expose] def treeOf (T : Set ℕ) : Set Node :=
  {w | ∀ j x : ℕ, 3 ≤ j → w[j]? = some x → Nat.pair j (encode (strs x)) ∈ T}

/-- The tree of a fan is positive. -/
theorem IsFan.positive (hT : IsFan C Ω T) : Positive C Ω (treeOf T) [] := by
  refine ⟨fun j x _ h ↦ by simp at h, fun w x _ h j y hj hy ↦ h j y hj ?_, fun w hw _ b hb m ↦ ?_⟩
  · rw [List.getElem?_append_left (List.getElem?_eq_some_iff.mp hy).1, hy]
  · obtain ⟨c, hc, h⟩ := hT.avoid b hb w.length
    refine ⟨label m (lst c) 0, ⟨by simp, by simpa using h⟩, fun j y hj hy ↦ ?_⟩
    rcases lt_or_ge j w.length with hlt | hge
    · rw [List.getElem?_append_left hlt] at hy
      exact hw j y hj hy
    · have hl := (List.getElem?_eq_some_iff.mp hy).1
      simp only [List.length_append, List.length_singleton] at hl
      obtain rfl : j = w.length := by omega
      obtain rfl : label m (lst c) 0 = y := by simpa using hy
      obtain ⟨l, rfl⟩ : ∃ l : List ℕ, encode l = c :=
        ⟨Denumerable.ofNat (List ℕ) c, Denumerable.encode_ofNat c⟩
      simpa using hc

/-- The tree of a fan is arithmetical in the fan. -/
theorem ar_treeOf {𝒩 : Set (Set ℕ)} (hA : ArithClosed 𝒩) (hT : T ∈ 𝒩) : Ar 𝒩 (· ∈ treeOf T) := by
  have hX : Ar 𝒩 (fun i : ℕ ↦ i ∈ T) := by unfold Ar; simpa using hT
  have hs : Primrec fun x ↦ encode (strs x) := Primrec.encode.comp primrec_strs
  have : Ar 𝒩 fun w : Node ↦ ∀ j x : ℕ, 3 ≤ j → w[j]? = some x →
      Nat.pair j (encode (strs x)) ∈ T := by
    arith hA [hX, hs, primrec_strs, Primrec₂.natPair]
  exact this

/-! ### Points -/

/-- A string is an initial segment of a point if the bits agree. -/
private theorem seg_eq_iff {x : ℕ → Bool} {t : Str} :
    seg x t.length = t ↔ ∀ (i : ℕ) (b : Bool), t[i]? = some b → x i = b := by
  constructor
  · intro h i b hb
    have hi := (List.getElem?_eq_some_iff.mp hb).1
    rw [← h] at hb
    simpa [seg, hi] using hb
  · intro h
    refine List.ext_getElem? fun i ↦ ?_
    rcases lt_or_ge i t.length with hi | hi
    · rw [List.getElem?_eq_getElem hi, ← h i _ (List.getElem?_eq_getElem hi)]
      simp [seg, hi]
    · rw [List.getElem?_eq_none hi, List.getElem?_eq_none (by simpa using hi)]

/-- The points with a given initial segment form a closed set. -/
private theorem isClosed_seg (t : Str) : IsClosed {x : ℕ → Bool | seg x t.length = t} := by
  simp only [seg_eq_iff, Set.ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun b ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply i) continuous_const

/-- The points with an initial segment in a finite set of strings form a closed set. -/
private theorem isClosed_exists_seg {U : Set Str} (hU : U.Finite) :
    IsClosed {x : ℕ → Bool | ∃ t ∈ U, seg x t.length = t} := by
  have : {x : ℕ → Bool | ∃ t ∈ U, seg x t.length = t} =
      ⋃ t ∈ U, {x : ℕ → Bool | seg x t.length = t} := by
    ext x
    simp
  exact this ▸ hU.isClosed_biUnion fun t _ ↦ isClosed_seg t

/-- A member of a string's initial segments is an initial segment of the point which continues the
string by zeros. -/
private theorem seg_getD {t u : Str} (h : u <+: t) :
    seg (fun i ↦ t.getD i false) u.length = u := by
  refine seg_eq_iff.mpr fun i b hb ↦ ?_
  obtain ⟨v, rfl⟩ := h
  simp [List.getElem?_append_left (List.getElem?_eq_some_iff.mp hb).1, hb]

/-- **A fan does not meet a covering line.** -/
theorem IsFan.false_of_meets (hT : IsFan C Ω T) (hΩ : {b | b ∈ Ω}.Countable) (hne : ∃ b, b ∈ Ω)
    (hℓ : ℓ.Covers C Ω) {w₀ : Node} (hm : Meets C ℓ (treeOf T) w₀) : False := by
  obtain ⟨b, hb⟩ := hΩ.exists_eq_range hne
  have hbΩ (i : ℕ) : b i ∈ Ω := hb.superset ⟨i, rfl⟩
  choose c hcT hc using fun j ↦ hT.avoid _ (hbΩ (j - 3)) j
  let n₀ := max 3 w₀.length
  let U (j : ℕ) : Set Str := {t | encode t ≤ ℓ.bd j ∧ t ∉ sec C (ℓ.idx j)}
  let V (j : ℕ) : Set Str := {t | encode t ∈ lst (c j)}
  have hU (j : ℕ) : (U j).Finite :=
    ((Set.finite_Iic (ℓ.bd j)).preimage encode_injective.injOn).subset fun t ht ↦ ht.1
  have hV (j : ℕ) : (V j).Finite :=
    ((lst (c j)).finite_toSet.preimage encode_injective.injOn).subset fun t ht ↦ ht
  let A (n : ℕ) : Set (ℕ → Bool) := {x | (∀ j < n, n₀ ≤ j → ∃ t ∈ U j, seg x t.length = t) ∧
    ∀ j < n, 3 ≤ j → ∃ t ∈ V j, seg x t.length = t}
  have hA (n : ℕ) : IsClosed (A n) := by
    have h (U : ℕ → Set Str) (hU : ∀ j, (U j).Finite) (m : ℕ) : IsClosed
        {x : ℕ → Bool | ∀ j < n, m ≤ j → ∃ t ∈ U j, seg x t.length = t} := by
      simp only [Set.ofPred_forall]
      exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
        isClosed_exists_seg (hU j)
    exact (h U hU n₀).inter (h V hV 3)
  have hAne (n : ℕ) : (A n).Nonempty := by
    obtain ⟨w, hw, -, hl, hon⟩ := hm n
    obtain ⟨t, h1, h2⟩ := hT.meet (w.map fun x ↦ encode (strs x)) ((List.range n).map c)
      (fun j d hj hd ↦ by
        obtain ⟨x, hx, rfl⟩ := by simpa using hd
        exact hw j x hj hx)
      (fun j d hj hd ↦ by
        obtain ⟨x, hx, rfl⟩ := by simpa using hd
        obtain ⟨-, rfl⟩ := List.getElem?_eq_some_iff.mp hx
        simpa using hcT _)
    refine ⟨fun i ↦ t.getD i false, fun j hj hnj ↦ ?_, fun j hj hj3 ↦ ?_⟩
    · have hx := List.getElem?_eq_getElem (hj.trans_le hl)
      obtain ⟨u, hu, hut⟩ := h1 j _ ((le_max_left _ _).trans hnj)
        (by rw [List.getElem?_map, hx]; rfl)
      rw [lst_encode] at hu
      obtain ⟨hg, hle⟩ := hon j _ ((le_max_right _ _).trans hnj) hx
      exact ⟨u, ⟨(le_of_mem_strs hu).trans hle, hg.2 _ hu⟩, seg_getD hut⟩
    · obtain ⟨u, hu, hut⟩ := h2 j (c j) hj3 (by simp [hj])
      exact ⟨u, hu, seg_getD hut⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed A
    (fun n x hx ↦ ⟨fun j hj ↦ hx.1 j (hj.trans n.lt_succ_self),
      fun j hj ↦ hx.2 j (hj.trans n.lt_succ_self)⟩) hAne (hA 0).isCompact hA
  have hx (n : ℕ) : x ∈ A n := Set.mem_iInter.mp hx n
  obtain ⟨d, hd, h⟩ := hℓ x n₀ fun j hj ↦ by
    obtain ⟨t, ⟨h1, h2⟩, h3⟩ := (hx (j + 1)).1 j j.lt_succ_self hj
    exact ⟨t.length, h3.symm ▸ h1, h3.symm ▸ h2⟩
  obtain ⟨i, rfl⟩ := hb.subset hd
  obtain ⟨t, ht, h3⟩ := (hx (i + 4)).2 (i + 3) (by omega) (by omega)
  refine hc (i + 3) _ ht ?_
  have h4 := h t.length
  rw [h3] at h4
  exact (show t ∈ sec C (b i) by simpa using h4)

/-! ### Models without fans -/

/-- **From lines to fans.** If every positive tree in the model meets a covering line, then the
model has no fan. -/
theorem noFan_of_meets (hΩ : {b | b ∈ Ω}.Countable) (hne : ∃ b, b ∈ Ω)
    (h : ∀ S : Set Node, Ar (reals W) (· ∈ S) → Positive C Ω S [] →
      ∃ ℓ w₀, Line.Covers C Ω ℓ ∧ Meets C ℓ S w₀) : NoFan W C Ω := fun T hT hf ↦ by
  obtain ⟨ℓ, w₀, hℓ, hm⟩ := h _ (ar_treeOf arithClosed_reals hT) hf.positive
  exact hf.false_of_meets hΩ hne hℓ hm

/-- The fan of a point: the lists with one member, an initial segment of the point. -/
private def pointFan (x : ℕ → Bool) : Set ℕ :=
  {n | ∃ (j : ℕ) (t : Str), n = Nat.pair j (encode [encode t]) ∧
    ∀ (i : ℕ) (b : Bool), t[i]? = some b → (b = true ↔ i ∈ {i | x i = true})}

/-- A point outside all members of the family gives a fan. -/
private theorem isFan_pointFan {x : ℕ → Bool} (hx : ∀ b ∈ Ω, ¬ InBody (sec C b) x) :
    IsFan C Ω (pointFan x) := by
  refine ⟨fun b hb j ↦ ?_, fun w w' hw hw' ↦ ?_⟩
  · obtain ⟨k, hk⟩ := not_forall.mp (hx b hb)
    refine ⟨_, ⟨j, seg x k, rfl, fun i b h ↦ ?_⟩, fun s hs ↦ ?_⟩
    · have := seg_eq_iff (x := x) (t := seg x k) |>.mp (by simp) i b h
      rw [← this]
      rfl
    · rw [lst_encode, List.mem_singleton] at hs
      exact hs ▸ hk
  · have key {v : Node} (hv : Fits (pointFan x) v) {N : ℕ} (hN : v.sum ≤ N) : Hits (seg x N) v := by
      intro j c hj hc
      obtain ⟨j', t, he, ht⟩ := hv j c hj hc
      obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp he
      refine ⟨t, by rw [lst_encode]; exact List.mem_singleton_self _, ?_⟩
      rw [eq_seg_of_bits ht]
      refine seg_prefix x (le_trans ?_ hN)
      refine le_trans ?_ (List.le_sum_of_mem (List.mem_of_getElem? hc))
      refine (length_le_encode t).trans ?_
      rw [encode_list_cons]
      exact (Nat.left_le_pair _ _).trans (Nat.le_succ _)
    exact ⟨_, key hw (Nat.le_add_right _ w'.sum), key hw' (Nat.le_add_left _ _)⟩

/-- If the model has no fan, then each point of the model belongs to a member of the family. -/
theorem NoFan.covered (h : NoFan W C Ω) {x : ℕ → Bool} (hx : {i | x i = true} ∈ reals W) :
    ∃ b ∈ Ω, InBody (sec C b) x := by
  by_contra! hno
  have hA := arithClosed_reals (V := W)
  have hX : Ar (reals W) (fun i : ℕ ↦ i ∈ {i | x i = true}) := by unfold Ar; simpa using hx
  obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ → Prop, Ar (reals W) Q ∧ ∀ i, i ∈ {i | x i = true} ↔ Q i :=
    ⟨_, hX, fun _ ↦ Iff.rfl⟩
  have h1 : Ar (reals W) fun n : ℕ ↦ ∃ (j : ℕ) (t : Str), n = Nat.pair j (encode [encode t]) ∧
      ∀ (i : ℕ) (b : Bool), t[i]? = some b → ((b = true → Q i) ∧ (Q i → b = true)) := by
    arith hA [hQ, Primrec₂.natPair]
  refine h (pointFan x) ?_ (isFan_pointFan hno)
  have h2 : Ar (reals W) (· ∈ pointFan x) := h1.of_iff fun n ↦ by
    simp only [pointFan, hQ', Set.mem_ofPred_eq, iff_def]
  unfold Ar at h2
  simpa using h2

/-- **From fans to a partition.** If the model has no fan, then the family is a partition of the
Cantor space of the model into closed sets. -/
theorem NoFan.closedPartitionIn (h : NoFan W C Ω) (hC : C ∈ W) (hΩ : Ω ∈ W)
    (hd : IsDisjoint C Ω) (hΩ1 : HasInjectionIn W Ω (aleph1In W)) : ClosedPartitionIn W :=
  closedPartitionIn_of_covered hC hΩ hd hΩ1 fun _ hy ↦ h.covered hy

end TopologyByExample.Forcing.PartitionTight
