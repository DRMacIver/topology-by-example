/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RetractionChains
public import TopologyByExample.OpenProblems.Resolved.DiagonalSystem
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.OrderIsoNat

/-!
# Finiteness along a chain of retractions

Let `C` be a chain of closed sets of a system on a compact Hausdorff space. An open neighbourhood of
the diagonal contains a pair `(u, v)` as soon as finitely many steps of the chain do not distinguish
`u` and `v`. If the neighbourhoods of the diagonal are chosen from one closure-preserving family and
the number of these steps is constant, then each point is moved by a fixed amount in only finitely
many steps.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.Retractions

/-- An infinite subset of a well-order contains a strictly increasing sequence. -/
theorem exists_strictMono_of_infinite {I : Type*} [LinearOrder I] [WellFoundedLT I] {s : Set I}
    (hs : s.Infinite) : ∃ a : ℕ → I, StrictMono a ∧ ∀ n, a n ∈ s := by
  have := hs.to_subtype
  let f : ℕ ↪ s := Infinite.natEmbedding s
  obtain ⟨g, h | h⟩ := exists_increasing_or_nonincreasing_subseq (· < ·) fun n ↦ (f n : I)
  · exact ⟨fun n ↦ f (g n), fun m n hmn ↦ h m n hmn, fun n ↦ (f (g n)).property⟩
  · exfalso
    have hanti : StrictAnti fun n ↦ (f (g n) : I) := fun m n hmn ↦
      lt_of_le_of_ne (not_lt.1 (h m n hmn)) fun h' ↦
        hmn.ne (g.injective (f.injective (Subtype.ext h'))).symm
    exact not_strictAnti_of_wellFoundedLT _ hanti

namespace System

variable {X : Type} [TopologicalSpace X] [CompactSpace X] {𝒮 : System X} {A : Set X}

/-- The step `β` of the chain does not distinguish `u` and `v`. -/
def Chain.Same (C : 𝒮.Chain A) (β : C.I) (u v : X) : Prop :=
  (𝒮.ret (C.R β) u = 𝒮.ret (C.R β) v ∧ 𝒮.ret (C.L β) u = 𝒮.ret (C.L β) v) ∨
    (𝒮.ret (C.R β) u = 𝒮.ret (C.L β) u ∧ 𝒮.ret (C.R β) v = 𝒮.ret (C.L β) v)

/-- An open neighbourhood of the diagonal contains all pairs which are not distinguished by finitely
many steps of the chain. -/
theorem Chain.exists_steps [T2Space X] (C : 𝒮.Chain A) {O : Set (X × X)} (hO : IsOpen O)
    (hd : ∀ x, (x, x) ∈ O) : ∃ (k : ℕ) (F : Fin k → C.I), ∀ u ∈ closure A, ∀ v ∈ closure A,
      𝒮.ret C.Z u = 𝒮.ret C.Z v → (∀ r, C.Same (F r) u v) → (u, v) ∈ O := by
  classical
  let h (s : C.I × 𝒮.T) (x : X) : ℝ :=
    𝒮.fn s.2 (𝒮.ret (C.R s.1) x) - 𝒮.fn s.2 (𝒮.ret (C.L s.1) x)
  have hh (s) : Continuous (h s) :=
    ((𝒮.continuous_fn _).comp (continuous_ret (C.closed_R _))).sub
      ((𝒮.continuous_fn _).comp (continuous_ret (C.closed_L _)))
  have hZ := continuous_ret (𝒮 := 𝒮) C.closed_Z
  let K : Set (X × X) := ((closure A ×ˢ closure A) ∩ Oᶜ) ∩ {p | 𝒮.ret C.Z p.1 = 𝒮.ret C.Z p.2}
  have hK : IsCompact K := (((isClosed_closure.prod isClosed_closure).inter
    hO.isClosed_compl).inter (isClosed_eq (hZ.comp continuous_fst)
      (hZ.comp continuous_snd))).isCompact
  obtain ⟨E, hE⟩ := hK.elim_finite_subfamily_closed (fun s ↦ {p : X × X | h s p.1 = h s p.2})
    (fun s ↦ isClosed_eq ((hh s).comp continuous_fst) ((hh s).comp continuous_snd)) (by
      rw [disjoint_left]
      rintro ⟨u, v⟩ ⟨⟨⟨hu, hv⟩, huv⟩, h0⟩ hall
      refine huv ?_
      have : u = v := 𝒮.separates A u v hu hv (C.fn_eq h0 fun β hβ ↦ ?_)
      · rw [this]
        exact hd v
      · refine 𝒮.separates (C.R β) _ _ (ret_mem (C.closed_R β) u) (ret_mem (C.closed_R β) v)
          fun t _ ↦ ?_
        have h1 : h (β, t) u = h (β, t) v := mem_iInter.1 hall (β, t)
        simp only [h, hβ] at h1
        linarith)
  let F := E.image Prod.fst
  refine ⟨F.card, fun r ↦ (F.equivFin.symm r).val, fun u hu v hv h0 hsame ↦ ?_⟩
  by_contra huv
  refine (disjoint_left.1 hE) (a := (u, v)) ⟨⟨⟨hu, hv⟩, huv⟩, h0⟩ (mem_iInter₂.2 ?_)
  intro s hs
  have h1 := hsame (F.equivFin ⟨s.1, Finset.mem_image_of_mem _ hs⟩)
  simp only [Equiv.symm_apply_apply] at h1
  change h s u = h s v
  rcases h1 with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · simp only [h, h1, h2]
  · simp only [h, h1, h2, sub_self]

/-- Finiteness for functions `g γ`, each living on one step of the chain, if the neighbourhoods of
the diagonal on which they vary by less than `ε` come from one closure-preserving family and depend
on the same number of steps. -/
theorem Chain.finite_steps (C : 𝒮.Chain A) {J Γ : Type} {B : J → Set (X × X)}
    (hB : ∀ J' : Set J, closure (⋃ i ∈ J', B i) = ⋃ i ∈ J', closure (B i))
    {a : Γ → C.I} {g : Γ → X → ℝ} (hgR : ∀ γ x, g γ (𝒮.ret (C.R (a γ)) x) = g γ x)
    (hgL : ∀ γ x, g γ (𝒮.ret (C.L (a γ)) x) = 0) {b : Γ → J} {ε : ℝ}
    (hb : ∀ γ u v, (u, v) ∈ closure (B (b γ)) → |g γ u - g γ v| < ε)
    {k : ℕ} {F : Γ → Fin k → C.I}
    (hF : ∀ γ, ∀ u ∈ closure A, ∀ v ∈ closure A, 𝒮.ret C.Z u = 𝒮.ret C.Z v →
      (∀ r, C.Same (F γ r) u v) → (u, v) ∈ B (b γ)) (x : X) :
    (a '' {γ | ε ≤ |g γ x|}).Finite := by
  by_contra hinf
  obtain ⟨α, hα, hmem⟩ := exists_strictMono_of_infinite hinf
  choose s hs hsα using hmem
  let 𝒰 : Ultrafilter ℕ := hyperfilter ℕ
  let M : ℕ → Set X := fun m ↦ C.L (α m)
  have hM (m : ℕ) : 𝒮.Closed (M m) := C.closed_L _
  have hMmono : Monotone M := C.L_mono.comp hα.monotone
  have hU : 𝒮.Closed (⋃ m, M m) := 𝒮.closed_iUnion hM hMmono.directed_le
  have hr (r : Fin k) : ∃ m₀, (∀ᶠ i in 𝒰, F (s i) r < α m₀) ∨
      ∀ m, ∀ᶠ i in 𝒰, ¬ F (s i) r < α m := by
    by_cases h : ∃ m₀, ∀ᶠ i in 𝒰, F (s i) r < α m₀
    · exact ⟨h.choose, Or.inl h.choose_spec⟩
    · refine ⟨0, Or.inr fun m ↦ ?_⟩
      rw [Ultrafilter.eventually_not]
      exact fun h' ↦ h ⟨m, h'⟩
  choose m₀ hm₀ using hr
  let μ := Finset.univ.sup m₀
  have hμ (r : Fin k) : (∀ᶠ i in 𝒰, F (s i) r < α μ) ∨ ∀ m, ∀ᶠ i in 𝒰, ¬ F (s i) r < α m := by
    refine (hm₀ r).imp_left fun h ↦ h.mono fun i hi ↦ hi.trans_le ?_
    exact hα.monotone (Finset.le_sup (Finset.mem_univ r))
  let y := 𝒮.ret (M μ) x
  let z := 𝒮.ret (⋃ m, M m) x
  have hzy (i : ℕ) (hi : μ ≤ i) : (z, y) ∉ closure (B (b (s i))) := by
    intro h
    have h1 := hb _ _ _ h
    have hR : C.R (α i) ⊆ ⋃ m, M m :=
      (C.R_subset_L (hα i.lt_succ_self)).trans (subset_iUnion M (i + 1))
    have hz : g (s i) z = g (s i) x := by
      rw [← hgR, hsα, ret_ret_of_subset (C.closed_R _) hU hR, ← hsα, hgR]
    have hy : g (s i) y = 0 := by
      have h2 : 𝒮.ret (C.L (α i)) y = y := ret_ret_of_superset (hM μ) (hM i) (hMmono hi) x
      rw [← h2, ← hsα, hgL]
    rw [hz, hy, sub_zero] at h1
    exact absurd (hs i) (not_le.2 h1)
  have hcl : (z, y) ∉ closure (⋃ j ∈ {j | ∃ i, μ ≤ i ∧ b (s i) = j}, B j) := by
    rw [hB]
    intro h
    obtain ⟨j, ⟨i, hi, rfl⟩, h⟩ := mem_iUnion₂.1 h
    exact hzy i hi h
  obtain ⟨m, hm, hxm⟩ := exists_ret_mem hM hMmono x
    (isClosed_closure.isOpen_compl.preimage (Continuous.prodMk_left y)) hcl μ
  let x' := 𝒮.ret (M m) x
  have hev : ∀ᶠ i in 𝒰, ∀ r, F (s i) r < α μ ∨ ¬ F (s i) r < α m := by
    rw [eventually_all]
    intro r
    rcases hμ r with h | h
    · exact h.mono fun i hi ↦ Or.inl hi
    · exact (h m).mono fun i hi ↦ Or.inr hi
  have hge : ∀ᶠ i in 𝒰, μ ≤ i := by
    have h : ∀ᶠ i in (atTop : Filter ℕ), μ ≤ i := eventually_ge_atTop μ
    rw [← Nat.cofinite_eq_atTop] at h
    exact hyperfilter_le_cofinite h
  obtain ⟨i, hi, hμi⟩ := (hev.and hge).exists
  have hMA (m) : closure (M m) ⊆ closure A := closure_mono (C.L_subset _)
  refine hxm (subset_closure (mem_iUnion₂.2 ⟨b (s i), ⟨i, hμi, rfl⟩, ?_⟩))
  refine hF (s i) x' (hMA m (ret_mem (hM m) x)) y (hMA μ (ret_mem (hM μ) x)) ?_ fun r ↦ ?_
  · rw [ret_ret_of_subset C.closed_Z (hM m) (C.Z_subset_L _),
      ret_ret_of_subset C.closed_Z (hM μ) (C.Z_subset_L _)]
  · rcases hi r with h | h
    · left
      have h1 := C.R_subset_L h
      have h2 := h1.trans (hMmono hm)
      have h3 := C.L_subset_R (F (s i) r)
      constructor
      · rw [ret_ret_of_subset (C.closed_R _) (hM m) h2, ret_ret_of_subset (C.closed_R _) (hM μ) h1]
      · rw [ret_ret_of_subset (C.closed_L _) (hM m) (h3.trans h2),
          ret_ret_of_subset (C.closed_L _) (hM μ) (h3.trans h1)]
    · right
      have h1 : M m ⊆ C.L (F (s i) r) := C.L_mono (not_lt.1 h)
      have h2 := hMmono hm
      have h3 := C.L_subset_R (F (s i) r)
      constructor
      · rw [ret_ret_of_superset (hM m) (C.closed_R _) (h1.trans h3),
          ret_ret_of_superset (hM m) (C.closed_L _) h1]
      · rw [ret_ret_of_superset (hM μ) (C.closed_R _) (h2.trans (h1.trans h3)),
          ret_ret_of_superset (hM μ) (C.closed_L _) (h2.trans h1)]

end System

end TopologyByExample.OpenProblems.Resolved.Retractions

end
