/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.Field.ZMod
public import TopologyByExample.OpenProblems.Solutions.TbeOp0049.Degrees

/-!
# Reduction to a symmetric map on a finite union of squares

Given a mean and nested open sets, its restriction to finitely many squares near the
diagonal takes values in the larger open set. Subdivision reduces local vanishing
to a degree bound for the diagonal of such a symmetric map on small singular cycles.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Schauder

open Set Function Convexity Filter Topology

variable {X : Type} [TopologicalSpace X]

/-- Pairs of points having a common label. -/
def Squares {ι P : Type} (A : ι → Set P) : Set (P × P) :=
  {p | ∃ i, p.1 ∈ A i ∧ p.2 ∈ A i}

/-- For each finite cover, does the diagonal of a symmetric map on the corresponding
union of squares kill small mod-two cycles in all sufficiently high degrees?
No bound uniform in the spaces or the cover is requested. -/
def SquareVanishing : Prop :=
  ∀ (P Y : Type) [TopologicalSpace P] [TopologicalSpace Y] [CompactSpace P] [T2Space P],
    ∀ (ι : Type) [Finite ι] (A : ι → Set P), (∀ i, IsOpen (A i)) →
      (∀ x, ∃ i, x ∈ A i) →
      ∀ (m : C(Squares A, Y)) (g : C(P, Y)),
        (∀ p q : Squares A, p.val.swap = q.val → m p = m q) →
        (∀ (x : P) (h : (x, x) ∈ Squares A), m ⟨(x, x), h⟩ = g x) →
        ∃ N, ∀ n ≥ N, ∀ c : ConcreteChain (ZMod 2) P n, Cycle c →
          OnBasis (fun t : Sim P n ↦ ∃ i, range t ⊆ A i) c →
          ∃ b, concreteBoundary (ZMod 2) Y n b = concreteMapChain (ZMod 2) g n c

private theorem eventually_binary {R : Type} [Field R] {V W : Set X}
    (hv : IsOpen V) (hw : IsOpen W) (hc : V ∪ W = univ) {n : ℕ} (c : ConcreteChain R X n) :
    ∀ᶠ k in atTop, OnBasis (IsSmallSimplex V W) ((sdSingular R X n ^ k) c) := by
  obtain ⟨r, hr⟩ := exists_sdSingular_pow_small R hv hw hc c
  filter_upwards [eventually_ge_atTop r] with k hk
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hk
  rw [Nat.add_comm r j, pow_add, Module.End.mul_eq_comp, LinearMap.comp_apply]
  exact sdSingular_pow_preserves_small R _ hr

/-- Every cycle has a homologous representative small for a finite open cover
equipped with a closed shrinking. -/
theorem exists_small_cycle {R : Type} [Field R] {ι : Type} [Finite ι]
    (A K : ι → Set X) (ha : ∀ i, IsOpen (A i)) (hk : ∀ i, IsClosed (K i))
    (hka : ∀ i, K i ⊆ A i) (hc : ∀ x, ∃ i, x ∈ K i)
    {n : ℕ} (c : ConcreteChain R X n) (hz : Cycle c) :
    ∃ d : ConcreteChain R X n, Cycle d ∧
      OnBasis (fun t : Sim X n ↦ ∃ i, range t ⊆ A i) d ∧
      ∃ e, c = d + concreteBoundary R X n e := by
  have hu (i : ι) : A i ∪ (K i)ᶜ = univ := by
    rw [eq_univ_iff_forall]
    exact fun _ ↦ or_iff_not_imp_right.mpr fun h ↦ hka i (not_not.mp h)
  obtain ⟨k, h⟩ := (eventually_all.mpr fun i ↦
    eventually_binary (ha i) (hk i).isOpen_compl (hu i) c).exists
  refine ⟨(sdSingular R X n ^ k) c, ?_, ?_, homotopySingularIter R X n k c, ?_⟩
  · cases n with
    | zero => trivial
    | succ n =>
      change concreteBoundary R X n c = 0 at hz
      rw [Cycle, ← LinearMap.comp_apply, concreteBoundary_comp_sdSingular_pow,
        LinearMap.comp_apply, hz, map_zero]
  · intro t ht
    let u := StdSimplex.single (R := ℝ) (0 : Fin (n + 1))
    obtain ⟨i, hi⟩ := hc (t u)
    exact ⟨i, (h i t ht).resolve_right fun hn ↦ hn (mem_range_self u) hi⟩
  · cases n with
    | zero => simp [sdSingular_zero, homotopySingularIter, homotopySingular_zero]
    | succ n =>
      change concreteBoundary R X n c = 0 at hz
      have he := LinearMap.congr_fun (homotopySingularIter_identity R X n k) c
      simp only [LinearMap.add_apply, LinearMap.comp_apply, hz, map_zero, add_zero,
        LinearMap.sub_apply, LinearMap.id_apply] at he
      rw [he]
      abel

private theorem squares_cover {X P : Type} [TopologicalSpace X] [TopologicalSpace P]
    [T2Space P] [CompactSpace P] (f : P × P → X) (hf : Continuous f)
    {V : Set X} (hv : IsOpen V) (hd : ∀ x, f (x, x) ∈ V) :
    ∃ (ι : Type) (_ : Finite ι) (A K : ι → Set P),
      (∀ i, IsOpen (A i)) ∧ (∀ i, IsClosed (K i)) ∧
      (∀ i, K i ⊆ A i) ∧ (∀ x, ∃ i, x ∈ K i) ∧ MapsTo f (Squares A) V := by
  have h (x : P) : ∃ A B : Set P, IsOpen A ∧ IsOpen B ∧ x ∈ B ∧
      closure B ⊆ A ∧ A ×ˢ A ⊆ f ⁻¹' V := by
    obtain ⟨U, W, hu, hw, hx, hy, h⟩ :=
      isOpen_prod_iff.mp (hv.preimage hf) x x (hd x)
    obtain ⟨B, hb, hxb, hsub⟩ := normal_exists_closure_subset isClosed_singleton
      (hu.inter hw) (singleton_subset_iff.mpr ⟨hx, hy⟩)
    exact ⟨U ∩ W, B, hu.inter hw, hb, hxb rfl, hsub, fun _ hz ↦ h ⟨hz.1.1, hz.2.2⟩⟩
  choose A B ha hb hx hba hm using h
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover B hb
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  refine ⟨s, inferInstance, fun i ↦ A i, fun i ↦ closure (B i),
    fun i ↦ ha i, fun _ ↦ isClosed_closure, fun i ↦ hba i, ?_, ?_⟩
  · intro x
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs (mem_univ x))
    exact ⟨⟨i, hi⟩, subset_closure hxi⟩
  · rintro p ⟨i, hi⟩
    exact hm i hi

/-- The finite-square problem implies the required high-degree vanishing for every
compact Hausdorff space with a continuous mean. -/
theorem localVanishing_of_squareVanishing [T2Space X] [CompactSpace X]
    (h : SquareVanishing) (m : X × X → X) (hm : Continuous m)
    (hd : ∀ x, m (x, x) = x) (hs : ∀ x y, m (x, y) = m (y, x)) :
    LocalVanishing (ZMod 2) X := by
  intro U V _ hv huv
  let P := closure U
  have : CompactSpace P := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  let f : P × P → X := fun p ↦ m (p.1.val, p.2.val)
  have hf : Continuous f := by unfold f; fun_prop
  have hv' (x : P) : f (x, x) ∈ V := by simpa [f, hd] using huv x.property
  obtain ⟨ι, hι, A, K, ha, hk, hka, hc, hf'⟩ := squares_cover f hf hv hv'
  let M : C(Squares A, V) := ⟨fun p ↦ ⟨f p, hf' p.property⟩,
    (hf.comp continuous_subtypeVal).subtype_mk _⟩
  let g : C(P, V) := ⟨fun x ↦ ⟨x, huv x.property⟩, continuous_subtypeVal.subtype_mk _⟩
  have hsym (p q : Squares A) (hp : p.val.swap = q.val) : M p = M q := by
    apply Subtype.ext
    change f p = f q
    rw [← hp]
    exact hs _ _
  obtain ⟨N, hn⟩ := h P V ι A ha
    (fun x ↦ (hc x).imp fun i hi ↦ hka i hi) M g hsym (fun x _ ↦ Subtype.ext (hd x))
  refine ⟨N, fun n hN c hcu hz ↦ ?_⟩
  obtain ⟨d, hd', hdz⟩ := inc_lift (hcu.mono (show U ⊆ P from subset_closure)) hz
  obtain ⟨a, haz, hsmall, e, he⟩ := exists_small_cycle A K ha hk hka hc d hdz
  obtain ⟨b, hb⟩ := hn n hN a haz hsmall
  refine ⟨_, inc_support V (b + concreteMapChain (ZMod 2) g (n + 1) e), ?_⟩
  rw [push_boundary, map_add, hb, push_boundary, ← map_add, ← he,
    ← LinearMap.comp_apply, ← concreteMapChain_comp]
  exact hd'

end TopologyByExample.OpenProblems.Schauder
