/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsStrongPair
public import TopologyByExample.Theorems.AlphaProductsApex
public import TopologyByExample.Theorems.CountableNetworkProducts
public import TopologyByExample.Theorems.LocalCountabilityImplications
public import TopologyByExample.Cardinals.LocalTightness
public import TopologyByExample.Theorems.CpFan
import all TopologyByExample.Spaces.LeafBundle013

/-!
# A square failing α₄ with countable strong fan tightness

Choose the supports using 𝔭 = 𝔠. The countable power of the joined space
has countable strong fan tightness. The two closed matrices already give a
closed subspace of its square that fails α₄ and fails to be sequential.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology Cardinal

namespace TopologyByExample.Alpha.Crossed.Strong

open TopologyByExample.Alpha.Matrix CardinalCharacteristics WedgeAt
open PowerMatrices (Near)

variable {I : Type} {F : Supports I} (H : Complete F)

private def proj (i : Coord) (z : ℕ → Joined (pair H)) : Side (pair H) i.2 :=
  match i.2 with
  | false => retractLeft (z i.1)
  | true => retractRight (z i.1)

private theorem continuous_proj (i : Coord) : Continuous (proj H i) := by
  rcases i with ⟨n, _ | _⟩
  · exact WedgeAt.continuous_retractLeft.comp (continuous_apply n)
  exact WedgeAt.continuous_retractRight.comp (continuous_apply n)

private def encode (z : ℕ → Joined (pair H)) : Tuple := fun i ↦ proj H i z

private theorem near_mem (b : Bool) (x : Side (pair H) b) {C : Set D}
    (h : ∀ A, Avoids (tests F b) A → (A ∩ C).Finite) : {y | Near C x y} ∈ 𝓝 x := by
  have ho : IsOpen {y : Side (pair H) b | Near C x y} := by
    intro hx A ha
    have he : x = ((0, 0) : D) := hx.elim Eq.symm And.left
    exact (h A ha).subset fun _ hy ↦
      ⟨hy.1, by_contra fun hn ↦ hy.2 (.inr ⟨he, hn⟩)⟩
  exact ho.mem_nhds (.inl rfl)

private theorem feasible {x : ℕ → Joined (pair H)} {u : ℕ → ℕ → ℕ → Joined (pair H)}
    (hc : ∀ n, x ∈ closure (range (u n))) :
    Feasible F (encode H x) (fun a ↦ encode H (u a.1 a.2)) := by
  intro n T
  have ht : ∀ᶠ y in 𝓝 x, ∀ t ∈ T, Near (t.2.elim (F (!t.1.2)) (fun a ↦ {a}))
      (encode H x t.1) (encode H y t.1) := by
    refine (Finset.eventually_all T).mpr ?_
    rintro ⟨i, j | a⟩ _
    · exact (continuous_proj H i).continuousAt.preimage_mem_nhds
        (near_mem H i.2 (proj H i x) fun _ h ↦ h _ (H.opposite i.2 j))
    exact (continuous_proj H i).continuousAt.preimage_mem_nhds
      (near_mem H i.2 (proj H i x) fun _ _ ↦ (finite_singleton a).inter_of_right _)
  obtain ⟨_, hy, m, rfl⟩ := mem_closure_iff_nhds.mp (hc n) _ ht
  exact ⟨m, hy⟩

private theorem tends_wedge {p : Pair} {z : Joined p} {u : ℕ → Joined p}
    (hl : Tendsto (retractLeft ∘ u) blocks (𝓝 (retractLeft z)))
    (hr : Tendsto (retractRight ∘ u) blocks (𝓝 (retractRight z))) :
    Tendsto u blocks (𝓝 z) := by
  refine tendsto_nhds.mpr fun W hW hz ↦ ?_
  cases z with
  | glue =>
    have hm := (WedgeAt.isOpen_iff W).mp hW
    have h₁ := hl.eventually (hm.1.eventually_mem (x := cell p false 0 0)
      (show (inl (cell p false 0 0) : Joined p) ∈ W by simpa using hz))
    have h₂ := hr.eventually (hm.2.eventually_mem (x := cell p true 0 0)
      (show (inr (cell p true 0 0) : Joined p) ∈ W by simpa using hz))
    filter_upwards [h₁, h₂] with n hn hm
    change u n ∈ W
    change (inl (retractLeft (u n)) : Joined p) ∈ W at hn
    change (inr (retractRight (u n)) : Joined p) ∈ W at hm
    cases h : u n with
    | glue => exact hz
    | left a =>
      rw [h] at hn
      exact (inl_of_ne a.property) ▸ (show (inl a.val : Joined p) ∈ W from hn)
    | right a =>
      rw [h] at hm
      exact (inr_of_ne a.property) ▸ (show (inr a.val : Joined p) ∈ W from hm)
  | left a =>
    have ho : IsOpen ({a.val} : Set (Side p false)) := fun h ↦ (a.property (Eq.symm h)).elim
    have h := hl.eventually (ho.eventually_mem (mem_singleton a.val))
    refine h.mono fun n hn ↦ ?_
    change retractLeft (u n) = a.val at hn
    cases h : u n with
    | glue | right =>
      rw [h] at hn
      exact (a.property hn.symm).elim
    | left b =>
      rw [h] at hn
      exact (show b = a from Subtype.ext hn) ▸ hz
  | right a =>
    have ho : IsOpen ({a.val} : Set (Side p true)) := fun h ↦ (a.property (Eq.symm h)).elim
    have h := hr.eventually (ho.eventually_mem (mem_singleton a.val))
    refine h.mono fun n hn ↦ ?_
    change retractRight (u n) = a.val at hn
    cases h : u n with
    | glue | left =>
      rw [h] at hn
      exact (a.property hn.symm).elim
    | right b =>
      rw [h] at hn
      exact (show b = a from Subtype.ext hn) ▸ hz

private theorem select {x : ℕ → Joined (pair H)} {u : ℕ → ℕ → ℕ → Joined (pair H)}
    (hc : ∀ n, x ∈ closure (range (u n))) :
    ∃ v : ℕ → ℕ × ℕ, StrictMono (fun n ↦ (v n).1) ∧
      Tendsto (fun n ↦ u (v n).1 (v n).2) blocks (𝓝 x) := by
  obtain ⟨v, hv, hl⟩ := H.limit (feasible H hc)
  have ht (i : Coord) : Tendsto (fun n ↦ proj H i (u (v n).1 (v n).2))
      blocks (𝓝 (proj H i x)) := by
    refine tendsto_nhds.mpr fun U hu hx ↦ hl i U hx fun h ↦ ?_
    exact hu (show ((0, 0) : D) ∈ U from h ▸ hx)
  exact ⟨v, hv, tendsto_pi_nhds.mpr fun i ↦ tends_wedge (ht (i, false)) (ht (i, true))⟩

private theorem enumerate {X : Type} [TopologicalSpace X] [ht : CountablyTightSpace X]
    (x : X) (S : Set X) (hx : x ∈ closure S) :
    ∃ u : ℕ → X, (∀ m, u m ∈ S) ∧ x ∈ closure (range u) := by
  obtain ⟨B, hb, hc, hx⟩ := ht.out S x hx
  have hB : B.Nonempty := by
    by_contra hn
    rw [Set.not_nonempty_iff_eq_empty.mp hn, closure_empty] at hx
    exact hx
  obtain ⟨s, rfl⟩ := hc.exists_eq_range hB
  exact ⟨s, fun _ ↦ hb (mem_range_self _), hx⟩

/-- One point per row keeps the common closure point in the countable power. -/
theorem power : FanTightness .one (ℕ → Joined (pair H)) := by
  have := countable_joined (pair H)
  have hn : CountableNetwork (ℕ → Joined (pair H)) :=
    CountableNetwork.power_iff.mpr CountableNetwork.of_countable
  have hl : LocallyCountableNetwork (ℕ → Joined (pair H)) := LocallyCountableNetwork.of_global
  have ht : CountablyTightSpace (ℕ → Joined (pair H)) :=
    Cardinals.tightness_of_locallyCountableNetwork
  constructor
  intro x S hs
  choose u hu hx using fun n ↦ enumerate x (S n) (hs n)
  obtain ⟨v, hv, hv'⟩ := select H hx
  let r (n) := (v n).1
  let m (k) := (v (invFun r k)).2
  refine ⟨fun k ↦ {u k (m k)}, fun k ↦ singleton_subset_iff.mpr (hu _ _),
    fun k ↦ CoverGames.Size.allows_singleton .one _, mem_closure_iff_nhds.mpr ?_⟩
  intro W hW
  obtain ⟨n, hn⟩ := blocks_exists (hv'.eventually (eventually_mem_set.mpr hW))
  refine ⟨u (v n).1 (v n).2, hn, mem_iUnion.mpr ⟨r n, ?_⟩⟩
  change u (r n) (v n).2 = u (r n) (v (invFun r (r n))).2
  rw [leftInverse_invFun (show Injective r from hv.injective) n]

/-- Under 𝔭 = 𝔠, one can use a pair of incompatible matrix tests with
countable strong fan tightness throughout the countable power. -/
theorem realize (h : pseudoIntersectionNumber = 𝔠) :
    ∃ p : Pair, FanTightness .one (ℕ → Joined p) := by
  obtain ⟨I, F, H⟩ := exists_complete h
  exact ⟨_, power H⟩

/-- A choice of the strengthened pair under the tower-number hypothesis. -/
def model (h : towerNumber = 𝔠) : Pair :=
  (realize (pseudoIntersectionNumber_eq_continuum_of_t_eq_c h)).choose

/-- Countable strong fan tightness for the chosen countable power. -/
theorem model_power (h : towerNumber = 𝔠) :
    FanTightness .one (ℕ → Joined (model h)) :=
  (realize (pseudoIntersectionNumber_eq_continuum_of_t_eq_c h)).choose_spec

/-- Countable strong fan tightness for the chosen square. -/
theorem model_square (h : towerNumber = 𝔠) :
    FanTightness .one (Joined (model h) × Joined (model h)) := by
  let X := Joined (model h)
  let f (z : X × X) (n : ℕ) := if n = 0 then z.1 else z.2
  have hc : Continuous f := continuous_pi fun n ↦ by
    by_cases hn : n = 0
    · simpa only [f, ite_eq_left hn] using
        (continuous_fst : Continuous (Prod.fst : X × X → X))
    simpa only [f, ite_eq_right hn] using
      (continuous_snd : Continuous (Prod.snd : X × X → X))
  have he : IsEmbedding f :=
    ⟨.of_comp hc ((continuous_apply 0).prodMk (continuous_apply 1)) IsInducing.id,
      fun _ _ e ↦ Prod.ext (congrFun e 0) (congrFun e 1)⟩
  exact FanTightness.of_isEmbedding he (model_power h)

end TopologyByExample.Alpha.Crossed.Strong
