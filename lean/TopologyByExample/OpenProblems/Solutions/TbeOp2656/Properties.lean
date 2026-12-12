/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2656.CompactOpen

/-!
# Shared properties of the two homeomorphism profiles

A single coordinate witnesses noncompactness, noncommutation and uncountability.
A label homomorphism onto the integers detects an element of infinite order.
A countable dense subset of the kernel obstructs countable dense homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

attribute [local instance] orbitTopology

theorem kernel_size : 𝔠 ≤ #label.ker := by
  obtain ⟨w, -⟩ := window_exists isOpen_univ univ_nonempty
  choose i hi using fun r : ℝ ↦ request.surjective (.inr (w, 1, r))
  have h (r : ℝ) := generator_spec (hi r)
  let f : ℝ → label.ker := fun r ↦ ⟨generator (i r), (h r).2.1⟩
  apply mk_real.symm.le.trans
  apply mk_le_of_injective (f := f)
  intro x y he
  have he' : generator (i x) = generator (i y) := congrArg Subtype.val he
  rcases lt_trichotomy (i x) (i y) with hxy | hxy | hxy
  · exact ((h y).2.2.2 _ hxy (h x).2.2.1 (by rw [he'])).elim
  · have heq := (hi x).symm.trans ((congrArg request hxy).trans (hi y))
    exact (Prod.mk.inj (Prod.mk.inj (Sum.inr.inj heq)).2).2
  · exact ((h x).2.2.2 _ hxy (h y).2.2.1 (by rw [he'])).elim

variable {I X : Type} [Group X] [TopologicalSpace X] {p : I → X →* orbitGroup}

theorem System.notCompact (h : System p) (i : I) : ¬ CompactSpace X := by
  intro hc
  let f := fun x ↦ pt (p i x)
  have hf : Continuous f := orbit_embedding.continuous.comp (h.continuous i)
  have hd : Dense (range f) := by
    apply dense_kernel_orbit.mono
    rintro _ ⟨g, hg, rfl⟩
    obtain ⟨x, hx⟩ := h.contains i ⟨g, hg⟩
    exact ⟨x, by rw [show f x = pt (p i x) from rfl, hx]⟩
  have hk := isCompact_range hf
  have he : range f = Set.univ := hk.isClosed.closure_eq.symm.trans hd.closure_eq
  exact NoncompactSpace.noncompact_univ (he ▸ hk : IsCompact (Set.univ : Set Plane))

theorem System.notCountable (h : System p) (i : I) : ¬ CountableHomeomorphismGroup X := by
  intro hc
  have := hc.out
  choose x hx using h.contains i
  have hinj : Function.Injective fun a ↦ leftShift h.left (x a) := by
    intro a b he
    have he' : x a * 1 = x b * 1 := Homeomorph.ext_iff.mp he 1
    exact Subtype.ext ((hx a).symm.trans ((congrArg (p i) (mul_right_cancel he')).trans (hx b)))
  exact aleph0_lt_continuum.not_ge (kernel_size.trans
    ((mk_le_of_injective hinj).trans mk_le_aleph0))

theorem System.notAbelian (h : System p) (i : I) : ¬ AbelianHomeomorphismGroup X := by
  intro hc
  obtain ⟨a, b, hab⟩ := label_noncomm
  obtain ⟨x, hx⟩ := h.contains i a
  obtain ⟨y, hy⟩ := h.contains i b
  have he : x * (y * 1) = y * (x * 1) :=
    Homeomorph.ext_iff.mp (hc.out (leftShift h.left y) (leftShift h.left x)) 1
  rw [mul_one, mul_one] at he
  have he' := congrArg (p i) he
  rw [map_mul, map_mul, hx, hy] at he'
  exact hab (Subtype.ext he')

theorem System.notTorsion (h : System p) (d : X →* Label) {x : X}
    (hx : d x = Multiplicative.ofAdd 1) : ¬ TorsionHomeomorphismGroup X := by
  intro ht
  obtain ⟨n, hn, he⟩ := ht.out (leftShift h.left x)
  change (fun y ↦ x * y)^[n] = id at he
  rw [mul_left_iterate] at he
  have he' : x ^ n * 1 = 1 := congrFun he 1
  rw [mul_one] at he'
  have hl := congrArg d he'
  rw [map_pow, hx, ← ofAdd_nsmul, map_one] at hl
  have hz : n • (1 : ℤ) = 0 := Multiplicative.ofAdd.injective hl
  exact hn.ne' (by simpa [nsmul_eq_mul] using hz)

theorem System.notCDH (h : System p) (d : X →* Label) {x : X}
    (hx : d x = Multiplicative.ofAdd 1) {D : Set X}
    (hc : D.Countable) (hd : Dense D) (hs : ∀ a ∈ D, d a = 1) :
    ¬ CountableDenseHomogeneousSpace X := by
  intro hh
  have hD : Dense (insert 1 (insert x D)) :=
    hd.mono (fun _ ha ↦ mem_insert_of_mem _ (mem_insert_of_mem _ ha))
  obtain ⟨f, hf⟩ := hh.out D _ hc hd ((hc.insert x).insert 1) hD
  have hval (a : X) (ha : a ∈ insert 1 (insert x D)) : d a = d (f 1) := by
    rw [← hf] at ha
    obtain ⟨b, hb, rfl⟩ := ha
    rw [h.translate f b, map_mul, hs b hb, mul_one]
  have he := (hval x (mem_insert_of_mem _ (mem_insert _ _))).trans
    (hval 1 (mem_insert _ _)).symm
  rw [hx, map_one d] at he
  exact one_ne_zero (Multiplicative.ofAdd.injective he : (1 : ℤ) = 0)

end TopologyByExample.OpenProblems.Solutions.TbeOp2656
