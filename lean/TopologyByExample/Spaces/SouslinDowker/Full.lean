/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SouslinDowker.Tree

/-!
# Full cones and simultaneous accumulation on the tree

Countability of antichains yields two uniform levels for any countable family of
sets of nodes. Above the first level each set is full or absent on every cone.
At a suitable higher limit level, each of the full sets appears cofinally along
every branch through its cone. These are the combinatorial facts underlying
Rudin's normality and covering arguments.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.SouslinDowker

namespace Tree

variable (T : Tree) {ι : Type} [Countable ι]

/-- Every extension of `x` has an extension in `Q`. -/
def Full (x : T.Node) (Q : Set T.Node) : Prop :=
  ∀ y, T.Prefix x y → ∃ z ∈ Q, T.Prefix y z

/-- Members of `Q` approach `x` strictly from below on its own branch. -/
def Accumulates (x : T.Node) (Q : Set T.Node) : Prop :=
  ∀ a < T.height x, ∃ z ∈ Q, T.Prefix z x ∧ a < T.height z ∧ T.height z < T.height x

/-- If a sufficiently high node has an extension in `Q`, it already has a predecessor
in `Q`. Indeed the minimal members of `Q` form a countable antichain. -/
theorem capture (Q : Set T.Node) :
    ∃ a, ∀ x, a < T.height x → (∃ y ∈ Q, T.Prefix x y) → ∃ z ∈ Q, T.Prefix z x := by
  let A := {z ∈ Q | ∀ y ∈ Q, T.Prefix y z → T.height z ≤ T.height y}
  have ha : A.Countable :=
    T.antichains A fun x hx y hy hn hp ↦ hn (T.eq_of_prefix hp
      (le_antisymm (T.height_le hp) (hy.2 x hx.1 hp)))
  obtain ⟨a, h⟩ := OmegaOne.bddAbove_of_countable (ha.image T.height)
  refine ⟨a, ?_⟩
  rintro x hx ⟨y, hy, hxy⟩
  obtain ⟨z, ⟨hz, hzy⟩, hm⟩ := (InvImage.wf T.height wellFounded_lt).has_min
    {z ∈ Q | T.Prefix z y} ⟨y, hy, T.refl _⟩
  have hza : z ∈ A := ⟨hz, fun w hw hwz ↦
    le_of_not_gt (hm w ⟨hw, T.trans hwz hzy⟩)⟩
  exact ⟨z, hz, T.compare hzy hxy ((h (mem_image_of_mem _ hza)).trans hx.le)⟩

private theorem above (a : OmegaOne) (f : ι → OmegaOne) :
    ∃ b, a < b ∧ ∀ i, f i < b := by
  obtain ⟨d, hd⟩ := OmegaOne.bddAbove_of_countable ((countable_range f).insert a)
  exact ⟨succ d, (hd (mem_insert _ _)).trans_lt (lt_succ d), fun i ↦
    (hd (mem_insert_of_mem _ (mem_range_self i))).trans_lt (lt_succ d)⟩

/-- Above one common level, meeting a cone already implies fullness on that cone. -/
theorem decide (Q : ι → Set T.Node) :
    ∃ a, ∀ x, a ≤ T.height x → ∀ i, (∃ y ∈ Q i, T.Prefix x y) → T.Full x (Q i) := by
  let D := fun i ↦ {y | ¬ ∃ z ∈ Q i, T.Prefix y z}
  choose a ha using fun i ↦ T.capture (D i)
  obtain ⟨b, _, hb⟩ := above ⊥ a
  refine ⟨b, ?_⟩
  rintro x hx i ⟨y, hy, hxy⟩ z hxz
  by_contra hn
  obtain ⟨w, hw, hwx⟩ := ha i x ((hb i).trans_le hx) ⟨z, hn, hxz⟩
  exact hw ⟨y, hy, T.trans hwx hxy⟩

private theorem capture_above (Q : ι → Set T.Node) (a : OmegaOne) :
    ∃ b, a < b ∧ ∀ y, T.height y = b → ∀ i, (∃ z ∈ Q i, T.Prefix y z) →
      ∃ w ∈ Q i, T.Prefix w y ∧ a < T.height w := by
  choose d hd using fun i ↦ T.capture {z ∈ Q i | a < T.height z}
  obtain ⟨b, hb, h⟩ := above a d
  refine ⟨b, hb, ?_⟩
  rintro y hy i ⟨z, hz, hyz⟩
  obtain ⟨w, ⟨hw, haw⟩, hwy⟩ := hd i y ((h i).trans_eq hy.symm)
    ⟨z, ⟨hz, (hb.trans_eq hy.symm).trans_le (T.height_le hyz)⟩, hyz⟩
  exact ⟨w, hw, hwy, haw⟩

/-- A higher limit level works simultaneously for every full cone and each of the
countably many sets. -/
theorem simultaneous (Q : ι → Set T.Node) (a : OmegaOne) :
    ∃ b, a < b ∧ IsSuccLimit b ∧ ∀ x, T.height x = a → ∀ i, T.Full x (Q i) →
      ∀ y, T.Prefix x y → T.height y = b → T.Accumulates y (Q i) := by
  choose f hf hf' using T.capture_above Q
  let t : ℕ → OmegaOne := fun n ↦ Nat.rec a (fun _ x ↦ f x) n
  have ht : StrictMono t := strictMono_nat_of_lt_succ fun n ↦ hf (t n)
  let b := ⨆ n, t n
  have hle : ∀ n, t n ≤ b := le_ciSup (OmegaOne.bddAbove_of_countable (countable_range t))
  have hlt (n) : t n < b := (ht (Nat.lt_succ_self n)).trans_le (hle (n + 1))
  have hex : ∀ d < b, ∃ n, d < t n := fun _ hd ↦ exists_lt_of_lt_ciSup hd
  have hl : IsSuccLimit b := by
    refine ⟨not_isMin_of_lt (hlt 0), isSuccPrelimit_iff_succ_lt.mpr fun d hd ↦ ?_⟩
    obtain ⟨n, hn⟩ := hex d hd
    exact (succ_le_of_lt hn).trans_lt (hlt n)
  refine ⟨b, hlt 0, hl, fun x hx i hi y hxy hy d hd ↦ ?_⟩
  obtain ⟨n, hn⟩ := hex d (hd.trans_eq hy)
  obtain ⟨z, hz, hzy⟩ := T.initial y (t (n + 1)) ((hlt (n + 1)).le.trans hy.ge)
  have hxz : T.Prefix x z := T.compare hxy hzy
    (hx.le.trans ((ht.monotone (Nat.zero_le (n + 1))).trans hz.ge))
  obtain ⟨w, hw, hwz, hw'⟩ := hf' (t n) z hz i (hi z hxz)
  exact ⟨w, hw, T.trans hwz hzy, hn.trans hw',
    (T.height_le hwz).trans_lt (hz.trans_lt ((hlt (n + 1)).trans_eq hy.symm))⟩

end Tree

end TopologyByExample.SouslinDowker
