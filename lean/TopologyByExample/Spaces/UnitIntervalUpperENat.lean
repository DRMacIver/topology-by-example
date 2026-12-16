/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.ArcJoining
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# An arc-connected space with the fixed-point property that is not a $d$-space

Let `P = ℕ∞` with the topology whose open sets are the upper sets, and `X = [0, 1] × P`.

* `X` is not a $d$-space: the directed set `{(0, n) : n ∈ ℕ}` lies in the closed set
  `[0, 1] × ℕ`, and no point of that closed set is an upper bound of it.
* `X` has the fixed-point property. Since `(s, ⊤)` specialises to every `(s, q)` and continuous
  maps preserve specialisation, a self-map `g` sends each fibre `{s} × P` into a single fibre
  `{h s} × P`, where `h s` is the first coordinate of `g (s, ⊤)`. The map `h` is a continuous
  self-map of `[0, 1]`, so it has a fixed point `s₀`, and `g` restricts to a monotone self-map
  of the complete lattice `{s₀} × P`, which has a fixed point by the Knaster–Tarski theorem.
* `X` is arc connected. A step function `[0, 1] → P` which is `p` up to some point and `q ≥ p`
  afterwards is continuous. For points `(s, p), (t, q)` with `p ≤ q` and `s ≠ t`, pair a segment
  from `s` to `t` with the step `p, q, q, …`; if `s = t` and `p < q`, go from `(s, p)` to
  `(s', p)` along a segment, and come back from `(s', p)` to `(s, q)` along the reversed segment
  labelled by the step function.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.UnitIntervalUpperENat

/-- The extended natural numbers, to be given the upper-set topology. -/
def P : Type := ℕ∞

/-- The order on `P`. -/
noncomputable instance : CompleteLinearOrder P := inferInstanceAs (CompleteLinearOrder ℕ∞)

/-- The upper-set topology on `P`. -/
noncomputable instance : TopologicalSpace P := Topology.upperSet P

/-- The topology on `P` is the upper-set topology. -/
instance : Topology.IsUpperSet P := ⟨rfl⟩

/-- A natural number as an element of `P`. -/
noncomputable def nat (n : ℕ) : P := (n : ℕ∞)

/-- The space `[0, 1] × P`. -/
abbrev X := I × P

/-- The specialisation order of `X`. -/
theorem specializes_iff {x y : X} : x ⤳ y ↔ x.1 = y.1 ∧ y.2 ≤ x.2 := by
  have h1 : x.1 ⤳ y.1 ↔ x.1 = y.1 := specializes_iff_eq
  have h2 : x.2 ⤳ y.2 ↔ y.2 ≤ x.2 := Topology.IsUpperSet.specializes_iff_le
  rw [specializes_prod, h1, h2]

/-! ### Not a $d$-space -/

/-- `X` is not a $d$-space. -/
theorem not_dSpace : ¬ DSpace X := by
  intro h
  let D : Set X := range fun n : ℕ => ((0 : I), nat n)
  have hdir : DirectedOn SpecLE D := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    refine ⟨((0 : I), nat (max m n)), ⟨max m n, rfl⟩, ?_, ?_⟩ <;>
      refine specLE_iff_specializes.2 (specializes_iff.2 ⟨rfl, ?_⟩)
    · exact (Nat.cast_le (α := ℕ∞)).2 (le_max_left m n)
    · exact (Nat.cast_le (α := ℕ∞)).2 (le_max_right m n)
  obtain ⟨s, hs, hsc⟩ := h.exists_lub_and_mem_closure D ⟨_, 0, rfl⟩ hdir
  have hC : IsClosed {x : X | x.2 < ⊤} :=
    (Topology.IsUpperSet.isClosed_iff_isLower.2 (IsLowerSet.Iio (⊤ : P))).preimage continuous_snd
  have hDC : D ⊆ {x : X | x.2 < ⊤} := by
    rintro _ ⟨n, rfl⟩
    exact ENat.natCast_lt_top n
  have hs2 : s.2 < ⊤ := hC.closure_subset_iff.2 hDC hsc
  obtain ⟨k, hk⟩ := ENat.ne_top_iff_exists.1 hs2.ne
  have hle := (specializes_iff.1 (specLE_iff_specializes.1 (hs.1 _ ⟨k + 1, rfl⟩))).2
  change ((k + 1 : ℕ) : ℕ∞) ≤ s.2 at hle
  rw [← hk, Nat.cast_le] at hle
  omega

/-! ### The fixed-point property -/

/-- `X` has the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty X := by
  refine ⟨fun g hg => ?_⟩
  let h : I → I := fun s => (g (s, ⊤)).1
  have hh : Continuous h := continuous_fst.comp (hg.comp (continuous_id.prodMk continuous_const))
  have hfib : ∀ s q, (g (s, q)).1 = h s := fun s q =>
    ((specializes_iff.1 ((specializes_iff.2 ⟨rfl, le_top⟩ : ((s, ⊤) : X) ⤳ (s, q)).map hg)).1).symm
  obtain ⟨s₀, -, hs₀⟩ := exists_mem_Icc_isFixedPt (f := h) hh.continuousOn
    (zero_le_one : (0 : I) ≤ 1) bot_le le_top
  let m : P →o P := ⟨fun q => (g (s₀, q)).2, fun q q' hqq' =>
    (specializes_iff.1 ((specializes_iff.2 ⟨rfl, hqq'⟩ : ((s₀, q') : X) ⤳ (s₀, q)).map hg)).2⟩
  refine ⟨(s₀, OrderHom.lfp m), Prod.ext ?_ (OrderHom.map_lfp m)⟩
  exact (hfib s₀ _).trans hs₀

/-! ### Arc connectedness -/

/-- The step function which is `p` up to `c` and `q` afterwards. -/
noncomputable def step (p q : P) (c : I) (u : I) : P := if u ≤ c then p else q

/-- For `p ≤ q`, the step function is continuous. -/
theorem continuous_step {p q : P} (hpq : p ≤ q) (c : I) : Continuous (step p q c) := by
  refine continuous_def.2 fun U hU => ?_
  rw [Topology.IsUpperSet.isOpen_iff_isUpperSet] at hU
  refine isOpen_iff_forall_mem_open.2 fun u hu => ?_
  by_cases huc : u ≤ c
  · have hp : p ∈ U := by simpa [step, huc] using hu
    refine ⟨univ, fun v _ => ?_, isOpen_univ, mem_univ _⟩
    by_cases hvc : v ≤ c
    · simpa [step, hvc] using hp
    · simpa [step, hvc] using hU hpq hp
  · have hq : q ∈ U := by simpa [step, huc] using hu
    refine ⟨{v | c < v}, fun v hv => ?_, isOpen_lt continuous_const continuous_id, not_le.1 huc⟩
    simpa [step, not_le.2 (show c < v from hv)] using hq

/-- An injective path between two points of `[0, 1]`. -/
theorem exists_injective_path_I {s t : I} (hst : s ≠ t) :
    ∃ α : Path s t, Function.Injective α :=
  arcJoined_of_segment_subset ((convex_Icc (0 : ℝ) 1).segment_subset s.property t.property) hst

/-- The path `u ↦ (α u, step p q 0 u)`. -/
noncomputable def labelled {s t : I} (α : Path s t) {p q : P} (hpq : p ≤ q) :
    Path ((s, p) : X) (t, q) where
  toFun u := (α u, step p q 0 u)
  continuous_toFun := α.continuous.prodMk (continuous_step hpq 0)
  source' := by simp [step]
  target' := by simp [step]

/-- A labelled path along an injective path is injective. -/
theorem injective_labelled {s t : I} {α : Path s t} (hα : Function.Injective α) {p q : P}
    (hpq : p ≤ q) : Function.Injective (labelled α hpq) :=
  fun _ _ huv => hα (congrArg Prod.fst huv)

/-- Points `x, y` with `x.2 ≤ y.2` are joined by an arc. -/
theorem arcJoined_of_le {x y : X} (hxy : x.2 ≤ y.2) : ArcJoined x y := by
  intro hne
  obtain ⟨s, p⟩ := x
  obtain ⟨t, q⟩ := y
  by_cases hst : s = t
  · subst hst
    have hpq : p ≠ q := fun h => hne (by rw [h])
    let s' : I := if s = 0 then 1 else 0
    have hs' : s ≠ s' := by
      by_cases h0 : s = 0
      · simp only [s', h0, ite_true]
        exact zero_ne_one
      · simp [s', h0]
    obtain ⟨α, hα⟩ := exists_injective_path_I hs'
    let β : Path ((s, p) : X) (s', p) := labelled α (le_refl p)
    let γ : Path ((s', p) : X) (s, q) := labelled α.symm hxy
    refine ⟨β.trans γ, injective_path_trans β γ (injective_labelled hα _)
      (injective_labelled (fun u v h => unitInterval.symm_bijective.injective (hα h)) _) ?_⟩
    intro u v huv
    have h1 : α u = α.symm v := congrArg Prod.fst huv
    have h2 : step p p 0 u = step p q 0 v := congrArg Prod.snd huv
    rw [show step p p 0 u = p by simp [step]] at h2
    have hv : v = 0 := by
      by_contra hv0
      have : ¬ v ≤ 0 := fun h => hv0 (le_antisymm h bot_le)
      exact hpq (by simpa [step, this] using h2)
    subst hv
    rw [α.symm.source] at h1
    exact ⟨hα (h1.trans α.target.symm), rfl⟩
  · obtain ⟨α, hα⟩ := exists_injective_path_I hst
    exact ⟨labelled α hxy, injective_labelled hα hxy⟩

/-- `X` is injectively path connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace X := by
  refine ⟨fun x y hne => ?_⟩
  rcases le_total x.2 y.2 with h | h
  · exact arcJoined_of_le h hne
  · exact (arcJoined_of_le h).symm hne

end TopologyByExample.UnitIntervalUpperENat
