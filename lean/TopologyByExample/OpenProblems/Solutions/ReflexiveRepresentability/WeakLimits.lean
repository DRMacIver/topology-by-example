/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Module.DoubleDual
public import Mathlib.Analysis.LocallyConvex.SeparatingDual
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Weak limits along ultrafilters in reflexive Banach spaces

Let `V` be a real normed space for which the canonical map `V → V**` is surjective (a reflexive
space). Along an ultrafilter, every bounded family in `V` has a weak limit in `V`, and every
bounded family of operators has a limit in the weak operator topology. We record these facts in
a concrete form, through the scalar limits `φ (u i) → φ w`, and two consequences used in the
study of isometric representations on reflexive spaces:

* weak operator limits, along one ultrafilter, of two mutually commuting families of operators
  commute with each other;
* given a word of operator sequences converging in the weak operator topology along a filter
  finer than the cofinite filter, increasing index lists can be chosen so that finitely many
  matrix coefficients of the product of the word are as close as required to those of the
  product of the limits.

## Main results

* `exists_forall_tendsto_dual`: weak limits of bounded families along ultrafilters.
* `exists_forall_tendsto_dual_apply`: weak operator limits of bounded operator families.
* `commute_of_forall_tendsto_dual_apply`: limits of commuting families commute.
* `exists_list_forall_abs_sub_lt`: the choice of increasing index lists.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function NormedSpace

namespace TopologyByExample.ReflexiveRepresentability

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- In a reflexive space, a bounded family has a weak limit along any ultrafilter: there is a
vector `w`, with the same norm bound, such that `φ (u i) → φ w` for every continuous linear
functional `φ`. -/
theorem exists_forall_tendsto_dual (hV : Surjective (inclusionInDoubleDual ℝ V))
    {ι : Type*} (𝒰 : Ultrafilter ι) (u : ι → V) {C : ℝ} (hu : ∀ i, ‖u i‖ ≤ C) :
    ∃ w : V, ‖w‖ ≤ C ∧ ∀ φ : StrongDual ℝ V, Tendsto (fun i => φ (u i)) 𝒰 (𝓝 (φ w)) := by
  have hC : 0 ≤ C := by
    obtain ⟨i⟩ : Nonempty ι := ⟨(𝒰.nonempty_of_mem univ_mem).some⟩
    exact (norm_nonneg _).trans (hu i)
  have hlim : ∀ φ : StrongDual ℝ V, ∃ L : ℝ,
      Tendsto (fun i => φ (u i)) 𝒰 (𝓝 L) ∧ ‖L‖ ≤ C * ‖φ‖ := by
    intro φ
    have hK : IsCompact (Metric.closedBall (0 : ℝ) (C * ‖φ‖)) := isCompact_closedBall _ _
    have hmem : ↑(𝒰.map fun i => φ (u i)) ≤ 𝓟 (Metric.closedBall (0 : ℝ) (C * ‖φ‖)) := by
      rw [le_principal_iff, Ultrafilter.coe_map, Filter.mem_map]
      refine Filter.univ_mem' fun i => ?_
      rw [Set.mem_preimage, mem_closedBall_zero_iff]
      calc ‖φ (u i)‖ ≤ ‖φ‖ * ‖u i‖ := φ.le_opNorm _
        _ ≤ ‖φ‖ * C := by gcongr; exact hu i
        _ = C * ‖φ‖ := mul_comm _ _
    obtain ⟨L, hL, hle⟩ := hK.ultrafilter_le_nhds _ hmem
    exact ⟨L, hle, mem_closedBall_zero_iff.1 hL⟩
  choose L hL hLb using hlim
  have hadd : ∀ φ ψ : StrongDual ℝ V, L (φ + ψ) = L φ + L ψ := fun φ ψ =>
    tendsto_nhds_unique (hL (φ + ψ)) (by simpa using (hL φ).add (hL ψ))
  have hsmul : ∀ (c : ℝ) (φ : StrongDual ℝ V), L (c • φ) = c * L φ := fun c φ =>
    tendsto_nhds_unique (hL (c • φ)) (by simpa using (hL φ).const_mul c)
  let Φ : StrongDual ℝ V →ₗ[ℝ] ℝ :=
    { toFun := L
      map_add' := hadd
      map_smul' := hsmul }
  obtain ⟨w, hw⟩ := hV (Φ.mkContinuous C hLb)
  have hφw : ∀ φ : StrongDual ℝ V, φ w = L φ := fun φ => by
    have := congrArg (fun F : StrongDual ℝ (StrongDual ℝ V) => F φ) hw
    simpa [Φ] using this
  refine ⟨w, norm_le_dual_bound ℝ w hC fun φ => ?_, fun φ => by simpa [hφw] using hL φ⟩
  rw [hφw]
  exact hLb φ

/-- In a reflexive space, a family of operators of norm at most one has a limit in the weak
operator topology along any ultrafilter. -/
theorem exists_forall_tendsto_dual_apply (hV : Surjective (inclusionInDoubleDual ℝ V))
    {ι : Type*} (𝒰 : Ultrafilter ι) (T : ι → V →L[ℝ] V) (hT : ∀ i, ‖T i‖ ≤ 1) :
    ∃ E : V →L[ℝ] V, ∀ (φ : StrongDual ℝ V) (x : V),
      Tendsto (fun i => φ (T i x)) 𝒰 (𝓝 (φ (E x))) := by
  have h : ∀ x : V, ∃ w : V, ‖w‖ ≤ 1 * ‖x‖ ∧
      ∀ φ : StrongDual ℝ V, Tendsto (fun i => φ (T i x)) 𝒰 (𝓝 (φ w)) := fun x =>
    exists_forall_tendsto_dual hV 𝒰 (fun i => T i x) fun i =>
      ((T i).le_opNorm x).trans (by gcongr; exact hT i)
  choose E hEn hE using h
  have hadd : ∀ x y : V, E (x + y) = E x + E y := fun x y =>
    (SeparatingDual.eq_iff_forall_dual_eq (R := ℝ)).2 fun φ =>
      tendsto_nhds_unique (hE (x + y) φ) (by simpa using (hE x φ).add (hE y φ))
  have hsmul : ∀ (c : ℝ) (x : V), E (c • x) = c • E x := fun c x =>
    (SeparatingDual.eq_iff_forall_dual_eq (R := ℝ)).2 fun φ =>
      tendsto_nhds_unique (hE (c • x) φ) (by simpa using (hE x φ).const_mul c)
  let Elin : V →ₗ[ℝ] V :=
    { toFun := E
      map_add' := hadd
      map_smul' := hsmul }
  exact ⟨Elin.mkContinuous 1 hEn, fun φ x => hE x φ⟩

/-- Limits in the weak operator topology, along the same filter, of two families of operators
that commute with each other, commute. -/
theorem commute_of_forall_tendsto_dual_apply {ι : Type*} {F : Filter ι} [F.NeBot]
    {T S : ι → V →L[ℝ] V} {P Q : V →L[ℝ] V}
    (hP : ∀ (φ : StrongDual ℝ V) (x : V), Tendsto (fun i => φ (T i x)) F (𝓝 (φ (P x))))
    (hQ : ∀ (φ : StrongDual ℝ V) (x : V), Tendsto (fun i => φ (S i x)) F (𝓝 (φ (Q x))))
    (hTS : ∀ i j, T i * S j = S j * T i) : P * Q = Q * P := by
  ext x
  refine (SeparatingDual.eq_iff_forall_dual_eq (R := ℝ)).2 fun φ => ?_
  have hSP : ∀ j, φ (S j (P x)) = φ (P (S j x)) := fun j => by
    refine tendsto_nhds_unique (hP (φ.comp (S j)) x) ?_
    have := hP φ (S j x)
    refine this.congr fun i => ?_
    have h := congrArg (fun A : V →L[ℝ] V => φ (A x)) (hTS i j)
    simpa using h
  have h1 := hQ φ (P x)
  simp_rw [hSP] at h1
  change φ (P (Q x)) = φ (Q (P x))
  exact tendsto_nhds_unique (hQ (φ.comp P) x) h1

/-- The product `s₁ n₁ * s₂ n₂ * ⋯` of a word `[s₁, s₂, …]` of sequences in a monoid, evaluated at
an index list `[n₁, n₂, …]`. -/
def wordProd {M : Type*} [Monoid M] (w : List (ℕ → M)) (ns : List ℕ) : M :=
  (List.zipWith (fun s n => s n) w ns).prod

@[simp] theorem wordProd_nil {M : Type*} [Monoid M] (ns : List ℕ) :
    wordProd ([] : List (ℕ → M)) ns = 1 := by
  simp [wordProd]

@[simp] theorem wordProd_cons_cons {M : Type*} [Monoid M] (s : ℕ → M) (w : List (ℕ → M))
    (n : ℕ) (ns : List ℕ) : wordProd (s :: w) (n :: ns) = s n * wordProd w ns := by
  simp [wordProd]

theorem map_wordProd {M M' : Type*} [Monoid M] [Monoid M'] (f : M →* M') (w : List (ℕ → M))
    (ns : List ℕ) : f (wordProd w ns) = wordProd (w.map (f ∘ ·)) ns := by
  induction w generalizing ns with
  | nil => simp
  | cons s w ih =>
    cases ns with
    | nil => simp [wordProd]
    | cons n ns => simp [ih]

/-- Choice of increasing index lists: given a word of operator sequences, each converging in the
weak operator topology along a filter finer than the cofinite filter, there are increasing index
lists, beyond any given bound, for which finitely many matrix coefficients of the product of the
word (preceded by a fixed operator `C`) are within prescribed tolerances of those of the product
of the limits. -/
theorem exists_list_forall_abs_sub_lt {F : Filter ℕ} [F.NeBot] (hF : ∀ N, ∀ᶠ n in F, N < n)
    (w : List ((ℕ → V →L[ℝ] V) × (V →L[ℝ] V)))
    (hw : ∀ p ∈ w, ∀ (φ : StrongDual ℝ V) (x : V),
      Tendsto (fun n => φ (p.1 n x)) F (𝓝 (φ (p.2 x))))
    {ι : Type*} [Finite ι] (φ : ι → StrongDual ℝ V) (u : ι → V) (η : ι → ℝ)
    (hη : ∀ i, 0 < η i) (C : V →L[ℝ] V) (N : ℕ) :
    ∃ ns : List ℕ, ns.length = w.length ∧ (∀ n ∈ ns, N < n) ∧ ns.Pairwise (· < ·) ∧
      ∀ i, |φ i (C (wordProd (w.map Prod.fst) ns (u i))) -
        φ i (C ((w.map Prod.snd).prod (u i)))| < η i := by
  induction w generalizing C N η with
  | nil => exact ⟨[], rfl, by simp, List.Pairwise.nil, fun i => by simpa [wordProd] using hη i⟩
  | cons p w ih =>
    set R := (w.map Prod.snd).prod with hR
    have hev : ∀ᶠ n in F, N < n ∧ ∀ i, |φ i (C (p.1 n (R (u i)))) - φ i (C (p.2 (R (u i))))|
        < η i / 2 := by
      refine (hF N).and (eventually_all.2 fun i => ?_)
      have ht := hw p (by simp) ((φ i).comp C) (R (u i))
      have := (Metric.tendsto_nhds.1 ht) (η i / 2) (half_pos (hη i))
      simpa [Real.dist_eq] using this
    obtain ⟨n₀, hn₀N, hn₀⟩ := hev.exists
    obtain ⟨ns, hlen, hgt, hpw, hest⟩ := ih (fun q hq => hw q (by simp [hq])) (fun i => η i / 2)
      (fun i => half_pos (hη i)) (C * p.1 n₀) n₀
    refine ⟨n₀ :: ns, by simp [hlen], ?_, ?_, fun i => ?_⟩
    · intro n hn
      rcases List.mem_cons.1 hn with rfl | hn
      · exact hn₀N
      · exact hn₀N.trans (hgt n hn)
    · exact List.pairwise_cons.2 ⟨hgt, hpw⟩
    · have e1 : wordProd ((p :: w).map Prod.fst) (n₀ :: ns) =
          p.1 n₀ * wordProd (w.map Prod.fst) ns := by
        simp
      have e2 : ((p :: w).map Prod.snd).prod = p.2 * R := by simp [hR]
      rw [e1, e2]
      have h1 := hest i
      have h2 := hn₀ i
      simp only [mul_apply_eq_comp] at h1 h2 ⊢
      calc |φ i (C (p.1 n₀ (wordProd (w.map Prod.fst) ns (u i)))) - φ i (C (p.2 (R (u i))))|
          ≤ |φ i (C (p.1 n₀ (wordProd (w.map Prod.fst) ns (u i)))) - φ i (C (p.1 n₀ (R (u i))))| +
            |φ i (C (p.1 n₀ (R (u i)))) - φ i (C (p.2 (R (u i))))| := abs_sub_le _ _ _
        _ < η i / 2 + η i / 2 := add_lt_add h1 h2
        _ = η i := add_halves _

end TopologyByExample.ReflexiveRepresentability
