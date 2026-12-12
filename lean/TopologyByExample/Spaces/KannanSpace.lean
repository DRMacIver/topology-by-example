/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KannanPorts
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# The Kannan–Rajagopalan–Hart topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Kannan

/-- One tree per integer, together with the two ends. -/
inductive Space
  | bot
  | top
  | pt (i : ℤ) (x : Node)

open Space

/-- Increasing or decreasing the layer number. -/
def adj (i : ℤ) (s : Bool) := if s then i - 1 else i + 1

/-- Nodes get distinct labels to select incomparable ultrafilters. -/
def label := reindex (ℤ × Node) ℕ

/-- Ultrafilter at an individual tree node. -/
def u (i : ℤ) (x : Node) : Ultrafilter D :=
  exists_incomparable.choose (label (i, x))

theorem u_le (i : ℤ) (x : Node) : (u i x : Filter D) ≤ rows :=
  exists_incomparable.choose_spec.1 _

theorem u_ne {i j : ℤ} {x y : Node} (h : pt i x ≠ pt j y) (g : D → D) :
    (u i x).map g ≠ u j y :=
  exists_incomparable.choose_spec.2 _ _ (fun he ↦ h
    (congrArg (fun p : ℤ × Node ↦ pt p.1 p.2) (label.injective he))) g

/-- The row coordinate tends to infinity while the tag is almost always zero. -/
theorem large (i : ℤ) (x : Node) {P : D → Prop}
    (h : ∀ᶠ n : ℕ in atTop, ∀ a : Aux, P (n, 0, a)) : ∀ᶠ d in (u i x : Filter D), P d := by
  apply u_le
  exact mem_bind.mpr ⟨_, h, fun n hn ↦ mem_map.mpr (univ_mem' fun a ↦ hn a)⟩

theorem late (i : ℤ) (x : Node) (n : ℕ) :
    ∀ᶠ d in (u i x : Filter D), n < d.1 :=
  large i x ((eventually_gt_atTop n).mono fun _ h _ ↦ h)

/-- The entire subtree above a letter in the assigned row. -/
def arm (p : Node × ℕ) (b : Branch) (y : Node) : Prop := (p.2, b) :: p.1 <:+ y

/-- Openness combines the tree conditions, the adjacent layers and the two tails. -/
structure Admissible (U : Set Space) : Prop where
  /-- The immediate children belong on an ultrafilter-large set. -/
  tree : ∀ i x, pt i x ∈ U → ∀ᶠ d in (u i x : Filter D), pt i (d :: x) ∈ U
  /-- At non-root even nodes take cofinitely many branches in each assigned row. -/
  bridge : ∀ i : ℤ, i % 2 = 0 → ∀ x, x ≠ [] → pt i x ∈ U → ∀ s,
    ∀ᶠ b in cofinite, ∀ y, arm (port s x) b y → pt (adj i s) y ∈ U
  /-- A lower tail at the negative end. -/
  lower : bot ∈ U → ∀ᶠ i in atBot, ∀ x, pt i x ∈ U
  /-- An upper tail at the positive end. -/
  upper : top ∈ U → ∀ᶠ i in atTop, ∀ x, pt i x ∈ U

instance : TopologicalSpace Space where
  IsOpen := Admissible
  isOpen_univ := ⟨fun _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial,
    fun _ _ _ _ _ _ ↦ Eventually.of_forall fun _ _ _ ↦ trivial,
    fun _ ↦ Eventually.of_forall fun _ _ ↦ trivial,
    fun _ ↦ Eventually.of_forall fun _ _ ↦ trivial⟩
  isOpen_inter := by
    intro U V hu hv
    constructor
    · exact fun i x h ↦ (hu.tree i x h.1).and (hv.tree i x h.2)
    · intro i he x hx h s
      filter_upwards [hu.bridge i he x hx h.1 s, hv.bridge i he x hx h.2 s] with b hb hc
      exact fun y hy ↦ ⟨hb y hy, hc y hy⟩
    · intro h
      filter_upwards [hu.lower h.1, hv.lower h.2] with i a b
      exact fun x ↦ ⟨a x, b x⟩
    · intro h
      filter_upwards [hu.upper h.1, hv.upper h.2] with i a b
      exact fun x ↦ ⟨a x, b x⟩
  isOpen_sUnion := by
    intro S hS
    constructor
    · rintro i x ⟨U, hu, hx⟩
      exact ((hS _ hu).tree i x hx).mono fun _ h ↦ mem_sUnion_of_mem h hu
    · rintro i he x hx ⟨U, hu, h⟩ s
      exact ((hS _ hu).bridge i he x hx h s).mono fun _ hb y hy ↦
        mem_sUnion_of_mem (hb y hy) hu
    · rintro ⟨U, hu, h⟩
      exact ((hS _ hu).lower h).mono fun i hi x ↦ mem_sUnion_of_mem (hi x) hu
    · rintro ⟨U, hu, h⟩
      exact ((hS _ hu).upper h).mono fun i hi x ↦ mem_sUnion_of_mem (hi x) hu

theorem open_iff {U : Set Space} : IsOpen U ↔ Admissible U := Iff.rfl

instance : Infinite Space := Infinite.of_injective (fun i : ℤ ↦ pt i [])
  (fun _ _ h ↦ (pt.inj h).1)

instance : Countable Space := by
  let f : Space → Bool ⊕ (ℤ × Node)
    | bot => .inl false
    | top => .inl true
    | pt i x => .inr (i, x)
  exact Function.Injective.countable (f := f) (by
    intro x y; cases x <;> cases y <;> simp [f])

/-- A layer of the space. -/
def layer (i : ℤ) : Set Space := range (pt i)

@[simp] theorem in_layer {i j : ℤ} {x : Node} : pt i x ∈ layer j ↔ j = i := by
  simp [layer]

/-- Unions of whole layers following the adjacency condition. -/
def block (P : ℤ → Prop) (l r : Prop) : Set Space := {x | match x with
  | bot => l
  | top => r
  | pt i _ => P i}

theorem block_open {P : ℤ → Prop} {l r : Prop}
    (ha : ∀ i, i % 2 = 0 → P i → ∀ s, P (adj i s))
    (hl : l → ∀ᶠ i in atBot, P i) (hr : r → ∀ᶠ i in atTop, P i) :
    IsOpen (block P l r) := by
  exact open_iff.mpr ⟨fun _ _ h ↦ Eventually.of_forall fun _ ↦ h,
    fun i hi _ _ h s ↦ Eventually.of_forall fun _ _ _ ↦ ha i hi h s,
    fun h ↦ (hl h).mono fun _ a _ ↦ a, fun h ↦ (hr h).mono fun _ a _ ↦ a⟩

/-- An odd layer is open. -/
theorem odd_open {i : ℤ} (hi : i % 2 = 1) : IsOpen (layer i) := by
  have he : layer i = block (· = i) False False := by
    ext x
    cases x <;> simp [layer, block, eq_comm]
  rw [he]
  exact block_open (fun j hj h ↦ by omega) False.elim False.elim

/-- Open tail starting at an odd layer. -/
theorem upper_open {i : ℤ} (hi : i % 2 = 1) :
    IsOpen (block (i ≤ ·) False True) :=
  block_open (fun j hj h s ↦ by unfold adj; split <;> omega)
    False.elim fun _ ↦ eventually_ge_atTop _

/-- Open tail ending at an odd layer. -/
theorem lower_open {i : ℤ} (hi : i % 2 = 1) :
    IsOpen (block (· ≤ i) True False) :=
  block_open (fun j hj h s ↦ by unfold adj; split <;> omega)
    (fun _ ↦ eventually_le_atBot _) False.elim

/-- An even layer together with its two neighbours. -/
theorem band_open {i : ℤ} (hi : i % 2 = 0) :
    IsOpen (block (fun j ↦ i - 1 ≤ j ∧ j ≤ i + 1) False False) :=
  block_open (fun j hj h s ↦ by unfold adj; split <;> omega) False.elim False.elim

end TopologyByExample.Kannan
