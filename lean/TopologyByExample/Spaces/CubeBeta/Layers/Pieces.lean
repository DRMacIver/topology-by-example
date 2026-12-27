/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Sets.Closeds

/-!
# Countable domains and partial assignments

The upper space is a subset of a binary cube. The level points will
be restrictions to a closed cofinal family of countable domains or
full assignments. We also record the encoding of a clopen family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CubeBeta.Layers

/-! ## Countable domains closed under finite-coordinate choices

A cofinal family of countable sets closed under directed countable unions
remains cofinal after imposing closure under a prescribed function from
finite coordinate tests to countable sets of coordinates.
-/

section

open Set Filter Topology Function

variable {B : Type}

/-- A cofinal family of countable domains closed under directed countable unions. -/
structure Domains (B : Type) where
  /-- The allowed small domains. -/
  family : Set (Set B)
  /-- Domains are countable. -/
  small : ∀ D ∈ family, D.Countable
  /-- Every countable set is contained in a domain. -/
  extend : ∀ Q : Set B, Q.Countable → ∃ D ∈ family, Q ⊆ D
  /-- Directed countable unions remain domains. -/
  union_mem : ∀ A : Set (Set B), A.Countable → A.Nonempty → DirectedOn (· ⊆ ·) A →
    A ⊆ family → ⋃₀ A ∈ family

namespace Domains

theorem countable_tests {D : Set B} (hd : D.Countable) :
    {F : Finset B | (F : Set B) ⊆ D}.Countable := by
  apply ((countable_ofPred_finite_subset hd).preimage (Finset.coe_injective (α := B))).mono
  intro F h
  exact ⟨F.finite_toSet, h⟩

variable (d : Domains B) (f : Finset B → Set B) (hf : ∀ F, (f F).Countable)

private def enlarge (D : Set B) : Set B :=
  D ∪ ⋃ F ∈ {F : Finset B | (F : Set B) ⊆ D}, f F

include hf in
private theorem enlarge_countable {D : Set B} (hd : D.Countable) :
    (enlarge f D).Countable :=
  hd.union ((countable_tests hd).biUnion fun F _ ↦ hf F)

include d hf in
theorem closed_extension {Q : Set B} (hq : Q.Countable) :
    ∃ D ∈ d.family, Q ⊆ D ∧ ∀ F : Finset B, (F : Set B) ⊆ D → f F ⊆ D := by
  choose g hg hs using d.extend
  obtain ⟨E, hE, he⟩ := d.extend _ hq
  let a : ℕ → d.family := Nat.rec ⟨E, hE⟩ fun _ A ↦
    ⟨g _ (enlarge_countable f hf (d.small _ A.property)), hg _ _⟩
  let b (n : ℕ) := (a n).val
  have hstep (n : ℕ) : enlarge f (b n) ⊆ b (n + 1) :=
    hs _ (enlarge_countable f hf (d.small _ (a n).property))
  have hm : Monotone b := monotone_nat_of_le_succ fun n ↦ subset_union_left.trans (hstep n)
  have hn : (range b).Nonempty := ⟨_, mem_range_self 0⟩
  have hd : DirectedOn (· ⊆ ·) (range b) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact ⟨_, mem_range_self (max i j), hm (le_max_left ..), hm (le_max_right ..)⟩
  refine ⟨_, d.union_mem _ (countable_range b) hn hd ?_,
    he.trans (subset_sUnion_of_mem (mem_range_self (f := b) 0)), ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (a n).property
  intro F hF
  obtain ⟨_, ⟨n, rfl⟩, hFn⟩ :=
    hd.exists_mem_subset_of_finite_of_subset_sUnion hn F.finite_toSet hF
  exact fun x hx ↦ mem_sUnion.mpr ⟨_, mem_range_self (n + 1),
    hstep n (Or.inr (mem_iUnion₂.mpr ⟨F, hFn, hx⟩))⟩

/-- The club refined by a countable closure rule. -/
def refine (hf : ∀ F, (f F).Countable) : Domains B where
  family := {D | D ∈ d.family ∧ ∀ F : Finset B, (F : Set B) ⊆ D → f F ⊆ D}
  small D hd := d.small D hd.1
  extend Q hq := by
    obtain ⟨D, hd, h, he⟩ := d.closed_extension f hf hq
    exact ⟨D, ⟨hd, he⟩, h⟩
  union_mem A ha hn hd hs := by
    refine ⟨d.union_mem A ha hn hd fun _ h ↦ (hs h).1, fun F hF ↦ ?_⟩
    obtain ⟨D, hD, hFD⟩ := hd.exists_mem_subset_of_finite_of_subset_sUnion hn F.finite_toSet hF
    exact ((hs hD).2 F hFD).trans (subset_sUnion_of_mem hD)

end Domains

end

/-! ## Partial assignments in a two-valued cube

The upper space is a subspace of a cube. Lower levels record its points
as well as all their restrictions to a family of countable coordinate
sets. Two kinds of interaction between levels will give the two spaces.
-/

section

open Filter Set Topology Function Cardinal

/-- Treatment of points above a given level. -/
inductive Mode where
  /-- Upper points can be required to disagree somewhere with the given piece. -/
  | cross
  /-- The compact set of compatible upper assignments is required. -/
  | fiber
  deriving DecidableEq

/-- Common inputs to the two layered examples. -/
structure Setup where
  /-- Coordinate set. -/
  B : Type
  /-- There are continuum many coordinates. -/
  size : #B = 𝔠
  /-- Allowed countable domains. -/
  d : Domains B
  /-- Upper space in the cube. -/
  T : Set (B → ZMod 2)
  /-- Every converging sequence in the upper space is eventually constant. -/
  still : ∀ (u : ℕ → T) (t : T), Tendsto u atTop (𝓝 t) → ∀ᶠ n in atTop, u n = t
  /-- Choice of upper neighbourhoods. -/
  style : Mode
  /-- The fibre version requires compactness. -/
  compact : style = .fiber → CompactSpace T

variable {P : Setup}

theorem Setup.uncountable (P : Setup) : Uncountable P.B :=
  aleph0_lt_mk_iff.mp (P.size.symm ▸ aleph0_lt_continuum)

theorem Setup.outside {D : Set P.B} (hd : D.Countable) : ∃ b, b ∉ D := by
  have := P.uncountable
  by_contra! h
  exact not_countable (α := P.B) (countable_univ_iff.mp ((eq_univ_of_forall h) ▸ hd))

/-- A partial assignment, set to zero off its domain for definiteness. -/
@[ext] structure Piece (P : Setup) where
  /-- Domain of definition. -/
  dom : Set P.B
  /-- Values on that domain, extended by zero. -/
  val : P.B → ZMod 2
  /-- A piece is either small or total. -/
  valid : dom ∈ P.d.family ∨ dom = Set.univ
  /-- The values are realized by a point of the upper space. -/
  realized : ∃ t : P.T, EqOn val t.val dom
  /-- The completion by zero. -/
  zero : ∀ b ∉ dom, val b = 0

namespace Piece

open Classical in
/-- Restriction of a point of the upper space. -/
def cut (t : P.T) (D : P.d.family) : Piece P where
  dom := D.val
  val b := if b ∈ D.val then t.val b else 0
  valid := .inl D.property
  realized := ⟨t, fun _ h ↦ ite_eq_left h⟩
  zero _ h := ite_eq_right h

/-- The unrestricted assignment. -/
def full (t : P.T) : Piece P where
  dom := Set.univ
  val := t.val
  valid := .inr rfl
  realized := ⟨t, fun _ _ ↦ rfl⟩
  zero _ h := (h trivial).elim

theorem full_injective : Injective (full (P := P)) :=
  fun _ _ h ↦ Subtype.ext (congrArg val h)

theorem full_not_small (t : P.T) : (full t).dom ∉ P.d.family := by
  intro h
  obtain ⟨b, hb⟩ := P.outside (P.d.small _ h)
  exact hb trivial

theorem cut_val (t : P.T) (D : P.d.family) {b : P.B} (hb : b ∈ D.val) :
    (cut t D).val b = t.val b := ite_eq_left hb

theorem ext_of_eqOn {p q : Piece P} (hd : p.dom = q.dom) (h : EqOn p.val q.val p.dom) :
    p = q := by
  refine Piece.ext hd (funext fun b ↦ ?_)
  by_cases hb : b ∈ p.dom
  · exact h hb
  exact (p.zero _ hb).trans (q.zero _ (hd ▸ hb)).symm

variable {p q r : Piece P} {t : P.T}

instance : PartialOrder (Piece P) where
  le p q := p.dom ⊆ q.dom ∧ EqOn p.val q.val p.dom
  le_refl _ := ⟨Subset.rfl, fun _ _ ↦ rfl⟩
  le_trans _ _ _ h k := ⟨h.1.trans k.1, fun _ hb ↦ (h.2 hb).trans (k.2 (h.1 hb))⟩
  le_antisymm _ _ h k := ext_of_eqOn (Subset.antisymm h.1 k.1) h.2

theorem dom_mono (h : p ≤ q) : p.dom ⊆ q.dom := h.1

theorem val_eq (h : p ≤ q) {b : P.B} (hb : b ∈ p.dom) : p.val b = q.val b := h.2 hb

theorem cut_le (t : P.T) (D : P.d.family) : cut t D ≤ full t :=
  ⟨subset_univ _, fun _ hb ↦ cut_val t D hb⟩

theorem cut_mono (t : P.T) {D E : P.d.family} (h : D.val ⊆ E.val) : cut t D ≤ cut t E :=
  ⟨h, fun _ hb ↦ (cut_val t D hb).trans (cut_val t E (h hb)).symm⟩

theorem choose_full (p : Piece P) : ∃ t : P.T, p ≤ full t := by
  obtain ⟨t, h⟩ := p.realized
  exact ⟨t, subset_univ _, h⟩

theorem eq_full (h : p.dom = Set.univ) (ht : p ≤ full t) : p = full t :=
  ext_of_eqOn h ht.2

theorem full_maximal (h : full t ≤ p) : p = full t :=
  (ext_of_eqOn (Subset.antisymm h.1 (subset_univ _)) h.2).symm

theorem eq_cut (h : p.dom ∈ P.d.family) (ht : p ≤ full t) :
    p = cut t ⟨p.dom, h⟩ :=
  ext_of_eqOn rfl fun _ hb ↦ (val_eq ht hb).trans (cut_val _ _ hb).symm

theorem forms (p : Piece P) :
    (∃ t D, p = cut t D) ∨ ∃ t, p = full t := by
  obtain ⟨t, ht⟩ := p.choose_full
  rcases p.valid with h | h
  · exact .inl ⟨_, _, eq_cut h ht⟩
  exact .inr ⟨_, eq_full h ht⟩

theorem small_of_not_total (h : ¬∃ t, p = full t) : p.dom ∈ P.d.family := by
  obtain ⟨t, D, rfl⟩ := p.forms.resolve_right h
  exact D.property

/-- Two pieces disagree at a coordinate in their common domain. -/
def Clash (p q : Piece P) : Prop :=
  ∃ b, b ∈ p.dom ∧ b ∈ q.dom ∧ p.val b ≠ q.val b

theorem Clash.symm (h : p.Clash q) : q.Clash p := by
  obtain ⟨b, hb, hc, hn⟩ := h
  exact ⟨b, hc, hb, hn.symm⟩

theorem Clash.mono (h : p.Clash q) (hp : p ≤ r) : r.Clash q := by
  obtain ⟨b, hb, hc, hn⟩ := h
  exact ⟨b, dom_mono hp hb, hc, fun he ↦ hn ((val_eq hp hb).trans he)⟩

theorem Clash.not_le (h : p.Clash q) : ¬p ≤ q := by
  obtain ⟨b, hb, _, hn⟩ := h
  exact fun hp ↦ hn (val_eq hp hb)

theorem le_of_compatible (h : ¬p.Clash q) (hd : p.dom ⊆ q.dom) : p ≤ q :=
  ⟨hd, fun b hb ↦ by_contra fun hn ↦ h ⟨b, hb, hd hb, hn⟩⟩

theorem compatible_full {t : P.T} : ¬p.Clash (full t) ↔ p ≤ full t :=
  ⟨fun h ↦ le_of_compatible h (subset_univ _), fun h hn ↦ hn.not_le h⟩

/-- Both pieces are defined on the finite test and agree there. -/
def Match (p q : Piece P) (F : Finset P.B) : Prop :=
  ∀ b ∈ F, b ∈ p.dom ∧ b ∈ q.dom ∧ p.val b = q.val b

variable {F G : Finset P.B}

theorem Match.symm (h : p.Match q F) : q.Match p F :=
  fun b hb ↦ ⟨(h b hb).2.1, (h b hb).1, (h b hb).2.2.symm⟩

theorem Match.trans (h : p.Match q F) (k : q.Match r F) : p.Match r F :=
  fun b hb ↦ ⟨(h b hb).1, (k b hb).2.1, (h b hb).2.2.trans (k b hb).2.2⟩

theorem Match.left (h : p.Match q F) : (F : Set P.B) ⊆ p.dom := fun b hb ↦ (h b hb).1

theorem Match.right (h : p.Match q F) : (F : Set P.B) ⊆ q.dom := h.symm.left

theorem Match.down (h : p.Match q F) (hs : G ⊆ F) : p.Match q G :=
  fun b hb ↦ h b (hs hb)

theorem match_of_le (hp : p ≤ q) (h : (F : Set P.B) ⊆ p.dom) : p.Match q F :=
  fun _ hb ↦ ⟨h hb, dom_mono hp (h hb), val_eq hp (h hb)⟩

theorem Match.up (h : p.Match q F) (hp : p ≤ r) : r.Match q F :=
  (match_of_le hp h.left).symm.trans h

theorem match_self (h : (F : Set P.B) ⊆ p.dom) : p.Match p F := match_of_le le_rfl h

theorem match_full (t : P.T) (F : Finset P.B) : (full t).Match (full t) F :=
  match_self (subset_univ _)

end Piece

end

/-! ## Clopen evaluations in a binary cube

A family of clopens gives a continuous map to the product of copies
of the discrete field with two elements. If the clopens distinguish
points of a compact space, this map is an embedding.
-/

section

open Set Topology Filter Function TopologicalSpace

variable {X B : Type} [TopologicalSpace X]

/-- All countable domains. -/
def countableDomains (B : Type) : Domains B where
  family := {D | D.Countable}
  small _ hd := hd
  extend D hd := ⟨D, hd, Subset.rfl⟩
  union_mem _ ha _ _ h := ha.sUnion fun _ hd ↦ h hd

open Classical in
/-- Evaluation at the given family of clopens. -/
def code (c : B → Clopens X) (x : X) (b : B) : ZMod 2 := if x ∈ c b then 1 else 0

theorem code_one {c : B → Clopens X} {x : X} {b : B} (h : x ∈ c b) :
    code c x b = 1 := by simp [code, h]

theorem code_zero {c : B → Clopens X} {x : X} {b : B} (h : x ∉ c b) :
    code c x b = 0 := by simp [code, h]

theorem code_eq {c : B → Clopens X} {x y : X} {b : B} :
    code c x b = code c y b ↔ (x ∈ c b ↔ y ∈ c b) := by
  by_cases hx : x ∈ c b <;> by_cases hy : y ∈ c b <;>
    simp [code, hx, hy, show (1 : ZMod 2) ≠ 0 by decide, show (0 : ZMod 2) ≠ 1 by decide]

theorem continuous_code (c : B → Clopens X) : Continuous (code c) := by
  apply continuous_pi
  intro b
  apply continuous_iff_continuousAt.mpr
  intro x
  by_cases hx : x ∈ c b
  · exact (continuousAt_const (y := (1 : ZMod 2))).congr
      (Filter.eventuallyEq_iff_exists_mem.mpr
        ⟨c b, (c b).isOpen.mem_nhds hx, fun _ h ↦ (code_one h).symm⟩)
  exact (continuousAt_const (y := (0 : ZMod 2))).congr
    (Filter.eventuallyEq_iff_exists_mem.mpr
      ⟨(c b : Set X)ᶜ, (c b).isClosed.isOpen_compl.mem_nhds hx, fun _ h ↦ (code_zero h).symm⟩)

theorem embedding_code [CompactSpace X] {c : B → Clopens X}
    (h : ∀ x y, (∀ b, x ∈ c b ↔ y ∈ c b) → x = y) : IsEmbedding (code c) :=
  ((continuous_code c).isClosedEmbedding
    (fun x y he ↦ h x y fun b ↦ code_eq.mp (congrFun he b))).isEmbedding

end

end TopologyByExample.CubeBeta.Layers
