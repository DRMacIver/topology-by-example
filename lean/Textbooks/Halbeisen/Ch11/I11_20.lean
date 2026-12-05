/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.20: the Rudin–Keisler order and isomorphism of ultrafilters

The item states two facts about the Rudin–Keisler order on ultrafilters on `ω`: the relation
`RudinKeislerLE` (`≤_RK`) is reflexive and transitive, and the relation `IsomorphicUltrafilters` (`≡_RK`)
is symmetric, reflexive and transitive over all ultrafilters on `ω`. Both relations are glossary definitions
with `imageUltrafilter` for the image `f(V)`. The equivalence relation is stated with the glossary predicate
`IsEquivalenceOn` on the whole type `Ultrafilter ℕ`, with the relation given as a set of pairs.

The proofs compose images of ultrafilters: the image of an ultrafilter under a composite is the image under the
composite, the identity fixes every ultrafilter, and the inverse of a bijection undoes its image. Mathlib has no
counterpart of the Rudin–Keisler order under this name, and the glossary defines it directly.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- The identity function shows that every ultrafilter is isomorphic to itself. -/
private theorem isomorphicUltrafilters_refl' (U : Ultrafilter ℕ) : IsomorphicUltrafilters U U :=
  ⟨id, Function.bijective_id, (Ultrafilter.map_id U).symm⟩

/-- The image of `V` under a bijection `f` is undone by the image under the inverse bijection. -/
private theorem map_symm_map_bijective (f : ℕ → ℕ) (hf : Function.Bijective f) (V : Ultrafilter ℕ) :
    Ultrafilter.map (⇑(Equiv.ofBijective f hf).symm) (Ultrafilter.map f V) = V := by
  rw [Ultrafilter.map_map]
  have hcomp : (⇑(Equiv.ofBijective f hf).symm ∘ f) = id :=
    funext fun x => (Equiv.ofBijective f hf).symm_apply_apply x
  rw [hcomp, Ultrafilter.map_id]

/-- Isomorphism of ultrafilters is symmetric: the inverse of the bijection witnesses the converse. -/
private theorem isomorphicUltrafilters_symm' {U V : Ultrafilter ℕ} (h : IsomorphicUltrafilters U V) :
    IsomorphicUltrafilters V U := by
  obtain ⟨f, hf, rfl⟩ := h
  exact ⟨⇑(Equiv.ofBijective f hf).symm, (Equiv.ofBijective f hf).symm.bijective,
    (map_symm_map_bijective f hf V).symm⟩

/-- Isomorphism of ultrafilters is transitive: the composite of two bijections is a bijection. -/
private theorem isomorphicUltrafilters_trans' {U V W : Ultrafilter ℕ} (hUV : IsomorphicUltrafilters U V)
    (hVW : IsomorphicUltrafilters V W) : IsomorphicUltrafilters U W := by
  obtain ⟨f, hf, rfl⟩ := hUV
  obtain ⟨g, hg, rfl⟩ := hVW
  exact ⟨f ∘ g, hf.comp hg, Ultrafilter.map_map W g f⟩

/-- Halbeisen 11.20(a). The Rudin–Keisler relation `≤_RK` is reflexive on ultrafilters on `ω`. -/
theorem rudinKeislerLE_refl (U : Ultrafilter ℕ) : RudinKeislerLE U U :=
  ⟨id, (Ultrafilter.map_id U).symm⟩

/-- Halbeisen 11.20(a). The Rudin–Keisler relation `≤_RK` is transitive on ultrafilters on `ω`. -/
theorem rudinKeislerLE_trans {U V W : Ultrafilter ℕ} (hUV : RudinKeislerLE U V)
    (hVW : RudinKeislerLE V W) : RudinKeislerLE U W := by
  obtain ⟨f, rfl⟩ := hUV
  obtain ⟨g, rfl⟩ := hVW
  exact ⟨f ∘ g, Ultrafilter.map_map W g f⟩

/-- Halbeisen 11.20(b). The relation `≡_RK` is an equivalence relation over the type of ultrafilters on `ω`. -/
theorem isomorphicUltrafilters_isEquivalenceOn :
    IsEquivalenceOn (Set.univ : Set (Ultrafilter ℕ)) {p : Ultrafilter ℕ × Ultrafilter ℕ | IsomorphicUltrafilters p.1 p.2} :=
  ⟨fun x _ => isomorphicUltrafilters_refl' x,
    fun _ _ _ _ => ⟨fun h => isomorphicUltrafilters_symm' h, fun h => isomorphicUltrafilters_symm' h⟩,
    fun _ _ _ _ _ _ hxy hyz => isomorphicUltrafilters_trans' hxy hyz⟩

end Halbeisen
