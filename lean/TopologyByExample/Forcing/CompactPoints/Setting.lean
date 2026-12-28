/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.GoodSets
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Sequence.NaturalNumbers

/-!
# Points of a compact space and a decreasing sequence of closed sets

Let `R` be a relation of being far between sets of natural numbers in a transitive model. We
consider `ω₁` ultrafilters, called points, and a decreasing sequence of length `ω₁` of sets of
points. A set `O` of natural numbers is good below `δ` if its complement is far from some set `K`
which belongs to a point of each of the first `δ` sets of the sequence. We suppose that then some
point in the closure of `K` belongs to all these sets; so this point is inside `O`.

If the relation has no free sequence of length `ω₁`, then for each point `p` inside `W` which
belongs to the first `δ` sets there is a countable family of good subsets of `W` which describes
the neighbourhoods of `p`: for each set `X` around `p` there are a member `O` of the family and
`α < δ` such that every point of the set with number `α` which contains `O` contains `X`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel TreePoset FarRelationRows

/-- The point with number `ξ` belongs to the set with number `α` of the sequence `I`. -/
def At (I ξ α : ZFSet.{u}) : Prop := ZFSet.pair ξ α ∈ I

/-- Each of the first `δ` sets of the sequence has a point which contains `K`. -/
def Meets (V : Set ZFSet.{u}) [TransitiveModel V] (k I δ K : ZFSet.{u}) : Prop :=
  ∀ α ∈ δ, ∃ ξ ∈ aleph1In V, At I ξ α ∧ In k ξ K

/-- The set `O` is good below `δ`: its complement is far from a set which meets the first `δ`
sets. -/
def Good (V : Set ZFSet.{u}) [TransitiveModel V] (R k I δ O : ZFSet.{u}) : Prop :=
  ∃ K ∈ realsIn V, Far R (co O) K ∧ Meets V k I δ K

/-- All points of the set with number `α` contain `b`. -/
def Within (V : Set ZFSet.{u}) [TransitiveModel V] (k I α b : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ aleph1In V, At I ξ α → In k ξ b

/-- All points of the set with number `α` which contain `O` contain `W`. -/
def Below (V : Set ZFSet.{u}) [TransitiveModel V] (k I O α W : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ aleph1In V, At I ξ α → In k ξ O → In k ξ W

/-- The relation `R`, the points given by `k` and the decreasing sequence given by the set `I` of
pairs of a point and a countable ordinal. -/
structure PointSetting (V : Set ZFSet.{u}) [TransitiveModel V] (R k I : ZFSet.{u}) : Prop
    extends FarRel V R where
  /-- The empty set is far from the set of all natural numbers. -/
  far_empty : Far R ∅ ZFSet.omega
  /-- The list of points belongs to the model. -/
  filt_mem : k ∈ V
  /-- The points consist of sets of natural numbers. -/
  filt_sub : k ⊆ ZFSet.prod (aleph1In V) (realsIn V)
  /-- Members of the points are not empty. -/
  nonempty : ∀ {ξ W}, In k ξ W → ∃ n, n ∈ W
  /-- The points are closed under intersections. -/
  inter : ∀ {ξ W W'}, In k ξ W → In k ξ W' → In k ξ (W ∩ W')
  /-- The points are closed under larger sets. -/
  up : ∀ {ξ W W'}, In k ξ W → W' ∈ realsIn V → W ⊆ W' → In k ξ W'
  /-- One of each set and its complement belongs to a point. -/
  ultra : ∀ {ξ W}, ξ ∈ aleph1In V → W ∈ realsIn V → In k ξ W ∨ In k ξ (co W)
  /-- The sequence belongs to the model. -/
  seq_mem : I ∈ V
  /-- The sequence consists of pairs of a point and a countable ordinal. -/
  seq_sub : I ⊆ ZFSet.prod (aleph1In V) (aleph1In V)
  /-- All points belong to the first set. -/
  at_zero : ∀ {ξ}, ξ ∈ aleph1In V → At I ξ ∅
  /-- The sequence decreases. -/
  at_anti : ∀ {ξ α β}, α ∈ β → At I ξ β → At I ξ α
  /-- The sets of the sequence are not empty. -/
  exists_at : ∀ {β}, β ∈ aleph1In V → ∃ ξ ∈ aleph1In V, At I ξ β
  /-- If `K` belongs to a point of each of the first `δ` sets, then some point in the closure of
  `K` belongs to all these sets. -/
  common : ∀ {δ K}, δ ∈ aleph1In V → ∅ ∈ δ → K ∈ realsIn V → Meets V k I δ K →
    ∃ ξ ∈ aleph1In V, (∀ α ∈ δ, At I ξ α) ∧ ∀ A ∈ realsIn V, Far R A K → ¬ In k ξ A

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I : ZFSet.{u}}
variable {A A' C F K O O' W W' X b δ ξ α β γ p : ZFSet.{u}}

theorem Below.mono (h : Below V k I O α W) (hO : ∀ ξ ∈ aleph1In V, In k ξ O' → In k ξ O)
    (hα : ∀ ξ ∈ aleph1In V, At I ξ β → At I ξ α) : Below V k I O' β W :=
  fun ξ hξ hβ hO' ↦ h ξ hξ (hα ξ hξ hβ) (hO ξ hξ hO')

namespace PointSetting

variable (S : PointSetting V R k I)

include S

theorem in_reals (h : In k ξ W) : ξ ∈ aleph1In V ∧ W ∈ realsIn V :=
  ZFSet.pair_mem_prod.mp (S.filt_sub h)

/-- A point does not contain two far sets. -/
theorem not_in_of_far (h : Far R A C) (hA : In k ξ A) : ¬ In k ξ C := fun hC ↦ by
  obtain ⟨n, hn⟩ := S.nonempty (S.inter hA hC)
  obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hn
  exact S.far.2.1 A (S.in_reals hA).2 C (S.in_reals hC).2 h n h1 h2

/-- The set of all natural numbers belongs to each point. -/
theorem in_omega (hξ : ξ ∈ aleph1In V) : In k ξ ZFSet.omega :=
  (S.ultra hξ omega_reals).resolve_right fun h ↦
    let ⟨_, hn⟩ := S.nonempty h
    (mem_co.mp hn).2 (mem_co.mp hn).1

theorem in_of_inside (hW : W ∈ realsIn V) (h : Inside V R k ξ W) : In k ξ W :=
  let ⟨_, hF, hFk, h⟩ := h
  S.up hFk hW (S.subset hW hF h)

theorem inside_inter (hW : W ∈ realsIn V) (hW' : W' ∈ realsIn V) (h : Inside V R k ξ W)
    (h' : Inside V R k ξ W') : Inside V R k ξ (W ∩ W') := by
  obtain ⟨F, hF, hFk, h⟩ := h
  obtain ⟨F', hF', hFk', h'⟩ := h'
  have hi := inter_reals hF hF'
  exact ⟨F ∩ F', hi, S.inter hFk hFk', S.co_inter hW hW' hi
    (S.mono_right (co_mem hW) hi hF (fun _ h ↦ (ZFSet.mem_inter.mp h).1) h)
    (S.mono_right (co_mem hW') hi hF' (fun _ h ↦ (ZFSet.mem_inter.mp h).2) h')⟩

/-- A larger number gives a smaller set. -/
theorem at_le (h : α ⊆ β) (hα : α ∈ aleph1In V) (hξβ : At I ξ β) : At I ξ α := by
  have hβ := (ZFSet.pair_mem_prod.mp (S.seq_sub hξβ)).2
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα)
    (isOrdinal_aleph1In.mem hβ) with h' | rfl | h'
  · exact S.at_anti h' hξβ
  · exact hξβ
  · exact (ZFSet.mem_irrefl _ (h h')).elim

theorem within_mono (h : Within V k I α b) (hs : α ⊆ β) (hα : α ∈ aleph1In V) :
    Within V k I β b :=
  fun ξ hξ hξβ ↦ h ξ hξ (S.at_le hs hα hξβ)

theorem within_inter (h : Within V k I α b) (h' : Within V k I α W) : Within V k I α (b ∩ W) :=
  fun ξ hξ hα ↦ S.inter (h ξ hξ hα) (h' ξ hξ hα)

omit S in
/-- A point inside `O` in the first sets of the sequence shows that `O` is good. -/
theorem good_of_inside (hξ : ξ ∈ aleph1In V) (h : Inside V R k ξ O) (hB : ∀ α ∈ δ, At I ξ α) :
    Good V R k I δ O :=
  let ⟨F, hF, hFk, h⟩ := h
  ⟨F, hF, h, fun α hα ↦ ⟨ξ, hξ, hB α hα, hFk⟩⟩

/-- **Points inside good sets.** Some point inside a good set belongs to the first sets of the
sequence. -/
theorem exists_point (hδ : δ ∈ aleph1In V) (h0 : ∅ ∈ δ) (hO : O ∈ realsIn V)
    (h : Good V R k I δ O) : ∃ ξ ∈ aleph1In V, Inside V R k ξ O ∧ ∀ α ∈ δ, At I ξ α := by
  obtain ⟨K, hK, hOK, hm⟩ := h
  obtain ⟨D, hD, h1, h2⟩ := S.between (co_mem hO) hK hOK
  obtain ⟨ξ, hξ, hξδ, hcl⟩ := S.common hδ h0 hK hm
  exact ⟨ξ, hξ, ⟨D, hD, (S.ultra hξ hD).resolve_right (hcl _ (co_mem hD) h2), h1⟩, hξδ⟩

/-! ### Definability -/

theorem definable_inside : Definable2 V (Inside V R k) := by
  have := S.filt_mem
  have := realsIn_mem (V := V)
  unfold Inside In Far
  refine DefinablePred.bex' (.const realsIn_mem) (.and ?_ ?_)
  · zfdef
  · exact .mem' (.pair (defTerm_co (.var 2)) (.var 0)) (.const S.rel_mem)

theorem definable_meets (hδ : δ ∈ V) : Definable1 V (Meets V k I δ) := by
  have h1 := aleph1In_mem (M := V)
  have h2 := S.filt_mem
  have h3 := S.seq_mem
  unfold Meets At In
  zfdef

theorem definable_good (hδ : δ ∈ V) : Definable1 V (Good V R k I δ) := by
  unfold Good Far
  exact DefinablePred.bex' (.const realsIn_mem) (.and
    (.mem' (.pair (defTerm_co (.var 1)) (.var 0)) (.const S.rel_mem))
      ((S.definable_meets hδ).app (.var 0)))

/-! ### Families of good sets -/

/-- Each set around the point `p` contains, on one of the first `δ` sets of the sequence, some
member of `C`. -/
def _root_.TopologyByExample.Forcing.CompactPoints.Covers
    (V : Set ZFSet.{u}) [TransitiveModel V] (R k I δ p C : ZFSet.{u}) : Prop :=
  ∀ X ∈ realsIn V, Inside V R k p X → ∃ O ∈ C, ∃ α ∈ δ, Below V k I O α X

/-- **Countable families of good sets.** If there is no free sequence, then for each point `p`
inside `W` which belongs to the first `δ` sets there is a countable family of good subsets of `W`
which describes the sets around `p`. -/
theorem exists_family (hF : NoFree V R) (hδ : δ ∈ aleph1In V) (h0 : ∅ ∈ δ)
    (hp : p ∈ aleph1In V) (hpB : ∀ α ∈ δ, At I p α) (hW : W ∈ realsIn V)
    (hWp : Inside V R k p W) :
    ∃ C ∈ V, C ⊆ realsIn V ∧ IsCountableIn V C ∧ (∀ O ∈ C, Good V R k I δ O ∧ O ⊆ W) ∧
      Covers V R k I δ p C := by
  have hP := realsIn_mem (V := V)
  have h1 := aleph1In_mem (M := V)
  have hk := S.filt_mem
  have hpV := trans h1 hp
  let z := ZFSet.sep (fun F ↦ ZFSet.pair p F ∈ k) (realsIn V)
  let J := ZFSet.sep (fun K ↦ ¬ Meets V k I δ K) (realsIn V)
  have hz : z ∈ V := sep_mem_of_definable (by zfdef) hP
  have hm := S.definable_meets (trans h1 hδ)
  have hJ : J ∈ V := sep_mem_of_definable (by zfdef [hm]) hP
  have hmJ {K} (hK : K ∈ realsIn V) : K ∉ J ↔ Meets V k I δ K := by
    rw [ZFSet.mem_sep, and_iff_right hK, not_not]
  have hin {X} (h : Inside V R k p X) : Around V R z X :=
    let ⟨F, hF, hFk, h⟩ := h
    ⟨F, hF, ZFSet.mem_sep.mpr ⟨hF, hFk⟩, h⟩
  obtain ⟨C, hC, hCs, hCc, hCg, hd⟩ := S.toFarRel.exists_family hF hJ
    (ZFSet.mem_sep.mpr ⟨mem_reals.mpr ⟨empty_mem V, ZFSet.empty_subset _⟩, fun h ↦
      let ⟨_, _, _, h⟩ := h _ h0
      let ⟨_, hn⟩ := S.nonempty h
      ZFSet.notMem_empty _ hn⟩) hz (fun K hK ↦ by
        obtain ⟨hK, hKp⟩ := ZFSet.mem_sep.mp hK
        exact (hmJ hK).mpr fun α hα ↦ ⟨p, hp, hpB α hα, hKp⟩)
    (fun K hK L hL ↦ by
      obtain ⟨hK, hKp⟩ := ZFSet.mem_sep.mp hK
      obtain ⟨hL, hLp⟩ := ZFSet.mem_sep.mp hL
      exact ZFSet.mem_sep.mpr ⟨inter_reals hK hL, S.inter hKp hLp⟩) hW (hin hWp)
  refine ⟨C, hC, hCs, hCc, fun O hO ↦ ⟨?_, (hCg O hO).2⟩, fun X hX hi ↦ ?_⟩
  · obtain ⟨K, hK, h, hKJ⟩ := (hCg O hO).1
    exact ⟨K, hK, h, (hmJ hK).mp hKJ⟩
  · obtain ⟨O, hO, h⟩ := hd X hX (hin hi)
    have h := (ZFSet.mem_sep.mp h).2
    unfold Meets at h
    push Not at h
    obtain ⟨α, hα, h⟩ := h
    exact ⟨O, hO, α, hα, fun ξ hξ hξα hξO ↦
      (S.ultra hξ hX).resolve_right fun hc ↦ h ξ hξ hξα (S.inter hξO hc)⟩

end PointSetting

end TopologyByExample.Forcing.CompactPoints
