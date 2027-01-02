/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Product.Labels
public import TopologyByExample.Theorems.Transversal.Product.Coordinates
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaReflection

/-!
# A product with two sources of convergent labels

If each of two factors supplies a converging sequence of distinct labels,
the ordinary full dichotomy on the product forces its unrestricted form
there. Infinitely many nonsingleton factors allow this argument at every
point, even if no single factor supplies such a sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

/-- Sequences tending to both coordinates allow all overlaps at their pair. -/
theorem fullAt_prod_iff_unrestricted_of_sequences {X Z : Type*}
    [TopologicalSpace X] [TopologicalSpace Z] {x : X} {z : Z}
    (hx : ∃ a : ℕ → X, Injective a ∧ Tendsto a atTop (𝓝 x))
    (hz : ∃ b : ℕ → Z, Injective b ∧ Tendsto b atTop (𝓝 z)) :
    FullAt (x, z) ↔ UnrestrictedFullAt (x, z) := by
  refine ⟨fun h ↦ ?_, fun h ↦ h.fullAt⟩
  obtain ⟨a, ha, hax⟩ := hx
  obtain ⟨b, hb, hbz⟩ := hz
  let e := Homeomorph.prodComm Z X
  have hc : FullAt (z, x) :=
    h.restrict e.injective (converges_image_iff e.isEmbedding rfl)
  exact (h.unrestricted_of_prod hb hbz).prod (hc.unrestricted_of_prod ha hax)

variable {I : Type*} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

private theorem labels_at (x : ∀ i, Y i) {s : ℕ → I} (hs : Injective s)
    (hn : ∀ n, Nontrivial (Y (s n))) :
    ∃ b : ℕ → ∀ i, Y i, Injective b ∧ Tendsto b atTop (𝓝 x) := by
  classical
  have ex (n : ℕ) : ∃ y : Y (s n), y ≠ x (s n) := by
    have := hn n
    exact exists_ne _
  choose y hy using ex
  let b (n : ℕ) := update x (s n) (y n)
  refine ⟨b, fun n m he ↦ ?_, tendsto_pi_nhds.mpr fun i ↦ ?_⟩
  · by_contra h
    apply hy n
    simpa only [b, update_self, update_of_ne (hs.ne h)] using congrFun he (s n)
  rw [← Nat.cofinite_eq_atTop]
  apply tendsto_const_nhds.congr'
  refine mem_cofinite.mpr (((finite_singleton i).preimage hs.injOn).subset ?_)
  intro n hn
  by_contra he
  exact hn (update_of_ne (Ne.symm he) (y n) x).symm

/-- With infinitely many nonsingleton carriers the two full dichotomies
agree at each point of the product, for arbitrary factor topologies. -/
theorem fullAt_pi_iff_unrestricted_of_infinite (x : ∀ i, Y i)
    (h : {i | Nontrivial (Y i)}.Infinite) :
    FullAt x ↔ UnrestrictedFullAt x := by
  classical
  refine ⟨fun hf ↦ ?_, fun hu ↦ hu.fullAt⟩
  let f := h.natEmbedding _
  let u (n : ℕ) := (f n).val
  have hu : Injective u := Subtype.val_injective.comp f.injective
  let P (i : I) := ∃ n, u (2 * n) = i
  let a (n : ℕ) : {i // P i} := ⟨u (2 * n), n, rfl⟩
  let b (n : ℕ) : {i // ¬P i} := ⟨u (2 * n + 1), by
    rintro ⟨m, hm⟩
    have := hu hm
    omega⟩
  have ha : Injective a := by
    intro m n he
    have : 2 * m = 2 * n := hu (congrArg (fun i : {i // P i} ↦ i.val) he)
    omega
  have hb : Injective b := by
    intro m n he
    have : 2 * m + 1 = 2 * n + 1 := hu (congrArg (fun i : {i // ¬P i} ↦ i.val) he)
    omega
  let e := Homeomorph.piEquivPiSubtypeProd P Y
  have hp : FullAt (e x) := hf.restrict e.symm.injective
    (converges_image_iff e.symm.isEmbedding (e.symm_apply_apply x))
  have hl := labels_at (e x).1 ha (fun n ↦ (f (2 * n)).property)
  have hr := labels_at (e x).2 hb (fun n ↦ (f (2 * n + 1)).property)
  have hc : UnrestrictedFullAt (e x) := (fullAt_prod_iff_unrestricted_of_sequences hl hr).mp hp
  exact hc.of_inducing e.isInducing

/-- An infinite set of nonsingleton factors makes disjoint rows sufficient
for the unrestricted full dichotomy on their product. -/
theorem full_pi_iff_unrestricted_of_infinite (h : {i | Nontrivial (Y i)}.Infinite) :
    FullTransversalDichotomy (∀ i, Y i) ↔ UnrestrictedFullTransversalDichotomy (∀ i, Y i) :=
  ⟨fun hf ↦ ⟨fun x ↦ (fullAt_pi_iff_unrestricted_of_infinite x h).mp (hf.out x)⟩,
    fun hu ↦ hu.full⟩

end TopologyByExample.Alpha
