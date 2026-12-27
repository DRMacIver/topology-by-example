/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Discrepancy

/-!
# Filling a principal extension with vanishing discrepancy

Over an acyclic domain there exists an unrestricted lift.
When the discrepancy with prescribed boundary data is exact
on all generators, adding the differentials of extended
primitives yields a lift respecting the prescribed data.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {B E Z X : SSet.{0}} {e : X ⟶ B} {f : E ⟶ Z} {p : ℕ}

theorem Normal.adjust (e : X ⟶ B) [Mono e] {z : Co X} (hz : Normal p z) (hd : d z = 0)
    (hc : cl z = 0) (hp : 0 < p) :
    ∃ y, Normal p y ∧ d y = 0 ∧ CellLike.pull e y = z := by
  cases p with
  | zero => omega
  | succ p =>
    obtain ⟨b, hb, he⟩ := hz.primitive hd hc
    obtain ⟨t, ht, ht'⟩ := hb.extend e
    exact ⟨_, ht.diff, d_d _, by rw [← d_pull, ht', he]⟩

theorem Principal.lift_acyclic {I : Type} {g : I → ℕ} (D : Principal f g)
    (hb : Acyclic B) (t : B ⟶ Z) : ∃ u : B ⟶ E, u ≫ f = t := by
  have he (i : I) : ∃ z, Normal (g i) z ∧ d z = pull t (D.a i) := by
    have hn := (D.closed.normal i).pull t
    have hd := (D.closed.pullback t).cycle i
    exact hn.primitive hd (positiveAcyclic_iff.mp hb.positive hn.pure hd)
  choose z hn hd using he
  obtain ⟨u, ⟨hu, _⟩, _⟩ := D.property t z hn hd
  exact ⟨u, hu⟩

namespace Generators.Coordinates

variable {P : Generators} (D : Coordinates f P) [Mono e]

theorem fill (t : B ⟶ Z) (a : X ⟶ E) (ha : a ≫ f = e ≫ t)
    (z : P.I → Co B) (hn : ∀ i, Normal (P.deg i) (z i))
    (hd : ∀ i, d (z i) = pull t (D.ext.a i))
    (hc : ∀ i, cl (pull e (z i) + pull a (D.ext.b i)) = 0) :
    ∃ w : B ⟶ E, w ≫ f = t ∧ e ≫ w = a := by
  have h (i : P.I) : ∃ y, Normal (P.deg i) y ∧ d y = 0 ∧
      pull e y = pull e (z i) + pull a (D.ext.b i) := by
    refine (((hn i).pull _).add ((D.ext.normal i).pull _)).adjust e ?_ (hc i) (D.positive i)
    rw [map_add, d_pull, d_pull, hd, D.ext.boundary, ← pull_comp a, ha, pull_comp, twice_zero]
  choose y hy hy' he using h
  obtain ⟨w, ⟨hw, hw'⟩, _⟩ := D.ext.property t (fun i ↦ z i + y i)
    (fun i ↦ (hn i).add (hy i)) (fun i ↦ by rw [map_add, hd, hy', add_zero])
  refine ⟨w, hw, D.ext.ext (by rw [Category.assoc, hw, ha]) ?_⟩
  exact fun i ↦ by rw [pull_comp, hw', map_add, he, cancel_left]

theorem zero {u : B ⟶ E} {a : X ⟶ E} (h : a ≫ f = e ≫ u ≫ f)
    (hz : ∀ i, (D.obstruction h).gen.val i = 0) :
    ∃ w : B ⟶ E, w ≫ f = u ≫ f ∧ e ≫ w = a := by
  apply D.fill (u ≫ f) a h (fun i ↦ pull u (D.ext.b i)) (fun i ↦ (D.ext.normal i).pull _)
  · exact fun i ↦ by rw [d_pull, D.ext.boundary, pull_comp]
  · exact fun i ↦ (D.generator h i).symm.trans (hz i)

end Generators.Coordinates

end TopologyByExample.CellLike
