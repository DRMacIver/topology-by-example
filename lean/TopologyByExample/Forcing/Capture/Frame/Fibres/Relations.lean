/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Fibres.Split

/-!
# Operations on jointly Borel relations

Tuples of constants and arbitrary coordinate selections are Borel
substitutions. Hence fixing one variable gives a Borel section. On its
domain a jointly Borel relation has a first-order definition in the model,
obtained from the joint test by the two projections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X m n a p f x B : ZFSet.{u}}
  {R S : ZFSet.{u} → ZFSet.{u} → Prop}

namespace Substitution

/-- The identity between copies of a power. -/
theorem identity (hx : X ∈ V) (hm : m ∈ ZFSet.omega) :
    ∃ f, Substitution V X m m f ∧ ∀ t ∈ tuples V X m, apply f t = t := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨f, hf, he⟩ := select hx (id : Fin k → Fin k)
  refine ⟨_, hf, fun t ht ↦ func_ext ((mem_tuples hx hm).mp (apply_mem_codomain hf.func ht))
    ((mem_tuples hx hm).mp ht) fun i hi ↦ ?_⟩
  obtain ⟨i, rfl⟩ := index_cases hi
  exact he _ ht i

/-- Substituting a fixed tuple in any number of variables. -/
theorem const (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (ha : a ∈ V) (ht : x ∈ tuples V X m) :
    ∃ f, Substitution V X m a f ∧ ∀ t ∈ tuples V X a, apply f t = x := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  have htf := (mem_tuples hx hm).mp ht
  choose v hv using fun i : Fin k ↦ Variable.const hx ha (apply_mem_codomain htf (index_mem i))
  obtain ⟨f, hf, hff, hr, he⟩ := Variable.tuple hx ha v
  refine ⟨_, ⟨hf, hff, hr⟩, fun t ht' ↦
    func_ext ((mem_tuples hx hm).mp (apply_mem_codomain hff ht')) htf fun i hi ↦ ?_⟩
  obtain ⟨i, rfl⟩ := index_cases hi
  exact (he _ ht' i).trans (hv i _ ht')

/-- Select, permute or repeat the output coordinates of a substitution. -/
theorem reindex (h : Substitution V X p a f) (hx : X ∈ V) (ha : a ∈ V)
    (hp : p ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega)
    {α : ZFSet.{u} → ZFSet.{u}} (hα : ∀ i ∈ m, α i ∈ p) :
    ∃ g, Substitution V X m a g ∧ ∀ t ∈ tuples V X a,
      ∀ i ∈ m, apply (apply g t) i = apply (apply f t) (α i) := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  have hv := trans (omega_mem (M := V)) hp
  have hf := h.mem
  have hvar (i : Fin k) :
      ∃ v : Variable V X a, ∀ t ∈ tuples V X a, v.get t = apply (apply f t) (α (zfNat i.val)) := by
    have hi := hα _ (index_mem i)
    have hi' := trans hv hi
    exact Variable.of_def hx ha (by zfdef [def_app, app_mem])
      (fun _ ht ↦ apply_mem_codomain ((mem_tuples hx hp).mp (apply_mem_codomain h.func ht)) hi)
      (h.read _ hi)
  choose v hv using hvar
  obtain ⟨g, hg, hgf, hr, he⟩ := Variable.tuple hx ha v
  refine ⟨_, ⟨hg, hgf, hr⟩, fun _ ht i hi ↦ ?_⟩
  obtain ⟨i, rfl⟩ := index_cases hi
  exact (he _ ht i).trans (hv i _ ht)

end Substitution

namespace BorelPair

/-- Restricting a jointly Borel relation to one parameter gives a Borel test. -/
theorem fibre (h : BorelPair V X m n R) (hx : X ∈ V)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) (ht : x ∈ tuples V X m) :
    Test V X n (R x) := by
  obtain ⟨f, hf, he⟩ := Substitution.const hx hm (trans omega_mem hn) ht
  obtain ⟨g, hg, he'⟩ := Substitution.identity hx hn
  exact (h _ hn _ _ hf hg).of_iff fun _ ht ↦ by rw [he _ ht, he' _ ht]

/-- Intersection preserves joint Borelness. -/
theorem and (h : BorelPair V X m n R) (h' : BorelPair V X m n S) (hx : X ∈ V) :
    BorelPair V X m n fun x y ↦ R x y ∧ S x y :=
  fun a ha f g hf hg ↦ (h a ha f g hf hg).and (h' a ha f g hf hg) hx (trans omega_mem ha)

/-- A Borel restriction on the second factor gives a jointly Borel test. -/
theorem right (hx : X ∈ V) (hn : n ∈ ZFSet.omega) (hb : B ∈ borel V X n) :
    BorelPair V X m n fun _ y ↦ y ∈ B := by
  have hv := trans (omega_mem (M := V)) hn
  exact fun _ ha _ _ _ hg ↦
    (Test.of_borel hx hv hb).pull hx hv (trans omega_mem ha) hg.mem hg.func hg.read

/-- The relation restricted to its domain has a first-order definition. -/
theorem definable (h : BorelPair V X m n R) (hx : X ∈ V)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) :
    Definable2 V fun x y ↦ x ∈ tuples V X m ∧ y ∈ tuples V X n ∧ R x y := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨s⟩ := exists_tupleSplit hx k l
  have ha := trans (borel_mem _ hx _ (trans omega_mem (zfNat_mem_omega (k+l)))) (s.borel h)
  have h₁ := s.left.mem
  have h₂ := s.right.mem
  have hd : Definable2 V fun x y ↦ ∃ t ∈ s.pullback R, apply s.fst t = x ∧ apply s.snd t = y := by
    zfdef [def_app, app_mem]
  refine hd.of_iff fun ρ _ ↦ ?_
  change (∃ t ∈ s.pullback R, apply s.fst t = ρ 0 ∧ apply s.snd t = ρ 1) ↔
    ρ 0 ∈ tuples V X (zfNat k) ∧ ρ 1 ∈ tuples V X (zfNat l) ∧ R (ρ 0) (ρ 1)
  constructor
  · rintro ⟨t, ht, he, he'⟩
    obtain ⟨ht, hr⟩ := ZFSet.mem_sep.mp ht
    rw [← he, ← he']
    exact ⟨apply_mem_codomain s.left.func ht, apply_mem_codomain s.right.func ht, hr⟩
  rintro ⟨hx', hy, hr⟩
  obtain ⟨t, ht, he, he'⟩ := s.join _ hx' _ hy
  exact ⟨_, ZFSet.mem_sep.mpr ⟨ht, by rwa [he, he']⟩, he, he'⟩

end BorelPair

end TopologyByExample.Forcing.CaptureFrame
