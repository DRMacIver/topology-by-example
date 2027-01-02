/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Topology.Separation.Basic

/-!
# Affine planes with tests on the lines

Let `K` be a field. Call a subset of the plane `K × K` open if it contains all but finitely many
points of every line that it meets. If `K` is uncountable, allow countably many exceptional points.
The topology retains all affine automorphisms, and every homeomorphism preserves lines.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.AffineLineTests

/-- A line meets the parabola in at most two points, so the intersection is finite. -/
theorem finite_parabola {K : Type} [Field K] (a b : K × K) :
    ({p : K × K | p.2 = p.1 ^ 2} ∩ (line[K, a, b] : Set (K × K))).Finite := by
  let D := {p : K × K | p.2 = p.1 ^ 2} ∩ (line[K, a, b] : Set (K × K))
  by_cases hs : D.Subsingleton
  · exact hs.finite
  obtain ⟨x, hx, y, hy, hxy⟩ := not_subsingleton_iff.mp hs
  have hl := affineSpan_pair_eq_of_mem_of_mem_of_ne hx.2 hy.2 hxy
  refine ((finite_singleton y).insert x).subset fun z hz ↦ ?_
  have hz' : z ∈ line[K, x, y] := hl.symm ▸ hz.2
  obtain ⟨t, ht⟩ := mem_affineSpan_pair_iff_exists_lineMap_eq.mp hz'
  have hx' : x.2 = x.1 ^ 2 := hx.1
  have hy' : y.2 = y.1 ^ 2 := hy.1
  have hz'' : z.2 = z.1 ^ 2 := hz.1
  have hm : (z.1 - x.1) * (z.1 - y.1) = 0 := by
    rw [← ht, AffineMap.lineMap_apply_module'] at hz'' ⊢
    change t * (y.2 - x.2) + x.2 = (t * (y.1 - x.1) + x.1) ^ 2 at hz''
    rw [hx', hy'] at hz''
    change (t * (y.1 - x.1) + x.1 - x.1) * (t * (y.1 - x.1) + x.1 - y.1) = 0
    linear_combination -hz''
  rcases mul_eq_zero.mp hm with h | h
  · exact Or.inl (Prod.ext (sub_eq_zero.mp h) (by rw [hz'', hx', sub_eq_zero.mp h]))
  · exact Or.inr (Prod.ext (sub_eq_zero.mp h) (by rw [hz'', hy', sub_eq_zero.mp h]))

variable {K : Type}

/-- A set is thin if it is finite, or countable while the field is uncountable. -/
def Thin (s : Set (K × K)) : Prop :=
  s.Finite ∨ Uncountable K ∧ s.Countable

/-- Subsets of thin sets are thin. -/
theorem Thin.subset {s t : Set (K × K)} (h : Thin s) (hs : t ⊆ s) : Thin t :=
  h.imp (fun hf ↦ hf.subset hs) (fun ⟨hu, hc⟩ ↦ ⟨hu, hc.mono hs⟩)

/-- The union of two thin sets is thin. -/
theorem Thin.union {s t : Set (K × K)} (h : Thin s) (g : Thin t) : Thin (s ∪ t) := by
  rcases h with hf | ⟨hu, hc⟩ <;> rcases g with gf | ⟨gu, gc⟩
  · exact .inl (hf.union gf)
  · exact .inr ⟨gu, hf.countable.union gc⟩
  · exact .inr ⟨hu, hc.union gf.countable⟩
  · exact .inr ⟨hu, hc.union gc⟩

/-- Preimages of thin sets under injective maps are thin. -/
theorem Thin.preimage {s : Set (K × K)} (h : Thin s) {f : K × K → K × K}
    (hf : Function.Injective f) : Thin (f ⁻¹' s) :=
  h.imp (fun ht ↦ ht.preimage hf.injOn) fun ⟨hu, ht⟩ ↦ ⟨hu, ht.preimage hf⟩

variable [Field K]

/-- The line through two points, as a set. -/
abbrev L (a b : K × K) : Set (K × K) := line[K, a, b]

/-- The topology in which a set is open if it contains all but a thin set of the points of every
line that it meets. -/
@[instance_reducible] def lineTopology (K : Type) [Field K] : TopologicalSpace (K × K) where
  IsOpen U := ∀ a b, ∀ x ∈ L a b, x ∈ U → Thin (L a b \ U)
  isOpen_univ := fun _ _ _ _ _ ↦ .inl (by simp)
  isOpen_inter := by
    intro U V hu hv a b x hx h
    exact ((hu a b x hx h.1).union (hv a b x hx h.2)).subset (by grind)
  isOpen_sUnion := by
    intro S hs a b x hx h
    obtain ⟨U, hu, hU⟩ := mem_sUnion.mp h
    exact (hs U hu a b x hx hU).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

attribute [local instance high] lineTopology

/-- A set that meets every line in a thin set is closed. -/
theorem closed_of_thin {s : Set (K × K)} (hs : ∀ a b, Thin (L a b ∩ s)) :
    IsClosed s := by
  apply isOpen_compl_iff.mp
  intro a b _ _ _
  simpa only [_root_.sdiff_compl] using hs a b

/-- Points are closed. -/
instance instT1 : T1Space (K × K) where
  t1 _ := closed_of_thin fun _ _ ↦ .inl ((finite_singleton _).subset inter_subset_right)

/-- Lines are closed. -/
theorem closed_line (a b : K × K) : IsClosed (L a b) := by
  apply isOpen_compl_iff.mp
  intro c d z hz h
  rw [_root_.sdiff_compl]
  refine .inl (Set.Subsingleton.finite ?_)
  intro x hx y hy
  by_contra hn
  have h₁ := affineSpan_pair_eq_of_mem_of_mem_of_ne hx.1 hy.1 hn
  have h₂ := affineSpan_pair_eq_of_mem_of_mem_of_ne hx.2 hy.2 hn
  apply h
  simpa only [L, h₁.symm.trans h₂] using hz

/-- Affine automorphisms are continuous. -/
theorem continuous_affine (e : (K × K) ≃ᵃ[K] (K × K)) : Continuous e := by
  rw [continuous_def]
  intro U hu a b x hx h
  have hm (y) (hy : y ∈ L a b) : e y ∈ L (e a) (e b) := by
    change y ∈ ((line[K, e a, e b]).comap (e : (K × K) →ᵃ[K] (K × K)) : Set _)
    rw [AffineSubspace.comap_span]
    simpa [← e.image_symm] using hy
  exact ((hu _ _ (e x) (hm _ hx) h).preimage e.injective).subset fun _ hy ↦
    ⟨hm _ hy.1, hy.2⟩

/-- An affine automorphism as a homeomorphism. -/
def act (e : (K × K) ≃ᵃ[K] (K × K)) : (K × K) ≃ₜ (K × K) where
  toEquiv := e.toEquiv
  continuous_toFun := continuous_affine e
  continuous_invFun := continuous_affine e.symm

/-- Affine automorphisms act transitively on the ordered pairs of distinct points. -/
theorem two : StronglyTwoHomogeneousSpace (K × K) where
  out a b c d hab hcd := by
    let u := LinearEquiv.toSpanNonzeroSingleton K (K × K) (b - a) (sub_ne_zero.mpr hab.symm)
    let v := LinearEquiv.toSpanNonzeroSingleton K (K × K) (d - c) (sub_ne_zero.mpr hcd.symm)
    obtain ⟨g, hg⟩ := Submodule.exists_linearEquiv_restrict_eq (u.symm.trans v)
    have hdiff : g (b - a) = d - c := by
      have h := hg (u 1)
      rw [LinearEquiv.trans_apply, u.symm_apply_apply] at h
      simpa [u, v] using h.symm
    refine ⟨act (AffineEquiv.ofLinearEquiv g a c), ?_, ?_⟩
    · change g (a - a) + c = c
      simp
    · change g (b - a) + c = d
      rw [hdiff, sub_add_cancel]

/-- Lines are not thin. -/
theorem large [Infinite K] {a b : K × K} (hne : a ≠ b) : ¬ Thin (L a b) := by
  let f : K → L a b := fun t ↦ ⟨_, AffineMap.lineMap_mem_affineSpan_pair t a b⟩
  have hi : Function.Injective f := fun _ _ h ↦
    AffineMap.lineMap_injective K hne (congrArg Subtype.val h)
  rintro (hf | ⟨hu, hc⟩)
  · have := hf.to_subtype
    have := Finite.of_injective f hi
    exact _root_.not_finite K
  · have := hc.to_subtype
    exact not_countable hi.countable

/-- A homeomorphism maps the line through two points onto the line through their images. -/
theorem image_line [Infinite K] (e : (K × K) ≃ₜ (K × K)) {a b : K × K}
    (hne : a ≠ b) : e '' L a b = L (e a) (e b) := by
  have step (g : (K × K) ≃ₜ (K × K)) {p q : K × K} (hpq : p ≠ q) :
      g '' L p q ⊆ L (g p) (g q) := by
    have hex : ∃ c d, ¬Thin (L c d ∩ g '' L p q) := by
      by_contra! hn
      have hc : IsClosed (g '' (L p q \ {p})) :=
        closed_of_thin fun c d ↦ (hn c d).subset
          (inter_subset_inter (Subset.refl _) (image_mono sdiff_subset))
      have hu := (hc.preimage g.continuous).isOpen_compl
      rw [Set.preimage_image_eq _ g.injective] at hu
      have hp : p ∈ L p q := left_mem_affineSpan_pair K p q
      have ht := hu p q p hp (by simp)
      exact large hpq ((ht.union (show Thin {p} from .inl (finite_singleton p))).subset
        (by grind))
    obtain ⟨c, d, hcd⟩ := hex
    have hs : g '' L p q ⊆ L c d := by
      by_contra hn
      obtain ⟨_, ⟨x, hx, rfl⟩, hh⟩ := not_subset.mp hn
      have hu := ((closed_line c d).preimage g.continuous).isOpen_compl
      have ht := hu p q x hx hh
      apply hcd
      refine (ht.preimage g.symm.injective).subset ?_
      rintro _ ⟨hy, y, hy', rfl⟩
      simpa using And.intro hy' hy
    have he := affineSpan_pair_eq_of_mem_of_mem_of_ne
      (hs (mem_image_of_mem g (left_mem_affineSpan_pair K p q)))
      (hs (mem_image_of_mem g (right_mem_affineSpan_pair K p q))) (g.injective.ne hpq)
    simpa only [L, he] using hs
  refine subset_antisymm (step e hne) ?_
  have hs := step e.symm (e.injective.ne hne)
  rw [e.symm_apply_apply, e.symm_apply_apply] at hs
  exact fun y hy ↦ ⟨_, hs (mem_image_of_mem _ hy), e.apply_symm_apply y⟩

/-- Two nonempty open sets meet on a line that meets both of them. -/
theorem connected [Infinite K] : PreconnectedSpace (K × K) := by
  constructor
  rintro U V hu hv _ ⟨x, _, hx⟩ ⟨y, _, hy⟩
  by_cases he : x = y
  · exact ⟨x, trivial, hx, he.symm ▸ hy⟩
  have h₁ := hu x y x (left_mem_affineSpan_pair K x y) hx
  have h₂ := hv x y y (right_mem_affineSpan_pair K x y) hy
  by_contra hn
  apply large he ((h₁.union h₂).subset ?_)
  intro z hz
  by_cases h : z ∈ U
  · exact .inr ⟨hz, fun h' ↦ hn ⟨z, trivial, h, h'⟩⟩
  exact .inl ⟨hz, h⟩

/-- The parabola is an infinite closed discrete set. -/
theorem not_compact [Infinite K] : ¬CompactSpace (K × K) := by
  intro _
  let P : Set (K × K) := {p | p.2 = p.1 ^ 2}
  have hc (s : Set (K × K)) (h : s ⊆ P) : IsClosed s := by
    refine closed_of_thin fun a b ↦ .inl ((finite_parabola a b).subset ?_)
    exact fun _ hx ↦ ⟨h hx.2, hx.1⟩
  have hi : P.Infinite := (infinite_range_of_injective
    (f := fun x : K ↦ (x, x ^ 2)) (fun _ _ h ↦ congrArg Prod.fst h)).mono
      (range_subset_iff.mpr fun _ ↦ rfl)
  apply hi ((hc P Subset.rfl).isCompact.finite ?_)
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  exact ⟨_, (hc (P \ {x}) sdiff_subset).isOpen_compl, by ext; grind⟩

/-- The translation by `(1, 0)`. -/
noncomputable def shift : (K × K) ≃ₜ (K × K) :=
  act (AffineEquiv.constVAdd K (K × K) (1, 0))

/-- The translation adds `1` to the first coordinate. -/
theorem step (x : K × K) : (shift x).1 = 1 + x.1 := rfl

/-- In characteristic zero the translation has infinite order. -/
theorem not_torsion [CharZero K] : ¬TorsionHomeomorphismGroup (K × K) := by
  intro h
  obtain ⟨n, hn, he⟩ := h.out shift
  have hf (m : ℕ) : ((shift : K × K → K × K)^[m] 0).1 = m := by
    induction m with
    | zero => exact (Nat.cast_zero (R := K)).symm
    | succ m ih => rw [Function.iterate_succ_apply', step, ih, Nat.cast_succ, add_comm]
  have hz := hf n
  rw [he] at hz
  exact hn.ne' (Nat.cast_eq_zero.mp (show (n : K) = 0 from hz.symm))

end TopologyByExample.AffineLineTests
