/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Descend.Slices
public import TopologyByExample.Forcing.Tracked.Tight
import TopologyByExample.Forcing.Tracked.Local
import TopologyByExample.Forcing.Definability.Choice

/-!
# Finding a lower bound inside a vertical section

At step n choose a pair in a small neighbourhood of the given
terminal point, with second coordinate in the closure of the
current condition and close to the missing ultrafilter. A cluster
point of these second coordinates belongs to the required vertical
section and to the closures of all the conditions. Countable tightness
at the missing ultrafilter gives the lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Descend

open TransitiveModel FarRelationRows CompactPoints

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}}
  {R k z E f x W : ZFSet.{u}}

/-- Each neighbourhood pair meets the given set with the second coordinate
in the closure of the indicated condition. -/
@[expose] def Approaches (V : Set ZFSet.{u}) [TransitiveModel V] (T : Space.{u})
    (R k z E x r : ZFSet.{u}) : Prop :=
  ∀ b ∈ T.B, x ∈ b → ∀ W ∈ realsIn V, Around V R z W →
    ∃ η ∈ aleph1In V, Adh V R k r (In k η) ∧ In k η W ∧
      ∃ y ∈ T.X, y ∈ b ∧ ZFSet.pair y η ∈ E

private theorem exists_point (S : PointList V R k) (hT : T.Good V) (hx : x ∈ T.X)
    (hE : E ∈ V) (hf : f ∈ V) (hfsub : ∀ n ∈ ZFSet.omega, apply f n ⊆ aleph1In V)
    (hfa : ∀ m ∈ ZFSet.omega, ∀ n ∈ m, CloserLe V R k (apply f m) (apply f n))
    (h : ∀ n ∈ ZFSet.omega, Approaches V T R k z E x (apply f n))
    (hW : W ∈ realsIn V) (ha : Around V R z W) :
    ∃ ξ ∈ aleph1In V, (∀ n ∈ ZFSet.omega, Adh V R k (apply f n) (In k ξ)) ∧
      JointAdh V T R k E x ξ ∧ In k ξ W := by
  obtain ⟨b, hb, hbf, hxb, hbase⟩ := Space.local_base hT hx
  obtain ⟨A, hA, hAz, hfar⟩ := ha
  obtain ⟨U, hU, hWU, hUA⟩ := S.between (co_mem hW) hA hfar
  have := hT.x_mem
  have := S.filt_mem
  have := (mem_reals.mp hU).1
  obtain ⟨g, hg, hgf, hg'⟩ := exists_selector_of_definable omega_mem aleph1In_mem
    (P := fun n η ↦ Adh V R k (apply f n) (In k η) ∧ ZFSet.pair η U ∈ k ∧
      ∃ y ∈ T.X, y ∈ apply b n ∧ ZFSet.pair y η ∈ E)
    (by zfdef [S.definable_adh]) fun n hn ↦
      h n hn _ (apply_mem_codomain hbf hn) (hxb _ hn) _ hU ⟨A, hA, hAz, hUA⟩
  obtain ⟨ξ, hξ, hcl⟩ := S.cluster g hg hgf
  refine ⟨ξ, hξ, ?_, ?_, ?_⟩
  · intro n hn B hB hm a ha hξa hfar
    obtain ⟨D, hD, hBD, hDa⟩ := S.between hB ha hfar
    obtain ⟨m, hmo, hnm, hno⟩ := hcl _ (co_mem hD) a ha hDa hξa n hn
    have hc := S.adh_trans (hfsub m hmo) (hfa m hmo n hnm) (hg' m hmo).1
    exact hc B hB hm D hD (((S.isUltra (apply_mem_codomain hgf hmo)).ultra hD).resolve_right hno)
      hBD
  · rintro B hB hxB O hO ⟨a, ha, hξa, hfar⟩
    obtain ⟨m, hm, hs⟩ := hbase B hB hxB
    obtain ⟨n, hn, hmn, hno⟩ := hcl _ (co_mem hO) a ha hfar hξa m hm
    obtain ⟨y, hy, hyb, he⟩ := (hg' n hn).2.2
    have hη := apply_mem_codomain hgf hn
    exact ⟨y, hy, _, hη, hs _ hn hmn hyb, ((S.isUltra hη).ultra hO).resolve_right hno, he⟩
  · refine ((S.isUltra hξ).ultra hW).resolve_right fun hco ↦ ?_
    obtain ⟨n, hn, -, hno⟩ := hcl _ hU _ (co_mem hW) (S.symm (co_mem hW) hU hWU) hco
      _ ZFSet.omega_zero
    exact hno (hg' n hn).2.1

/-- A common lower bound whose whole section belongs to the product closure. -/
theorem exists_lower (S : PointList V R k) (hT : T.Good V) (hx : x ∈ T.X)
    (hz : z ∈ V) (hzu : IsUltra V (· ∈ z)) (hF : NoFree V R)
    (hE : E ∈ V) (hf : f ∈ V) (hfsub : ∀ n ∈ ZFSet.omega, apply f n ⊆ aleph1In V)
    (hfa : ∀ m ∈ ZFSet.omega, ∀ n ∈ m, CloserLe V R k (apply f m) (apply f n))
    (h : ∀ n ∈ ZFSet.omega, Approaches V T R k z E x (apply f n)) :
    ∃ s ∈ closers V (aleph1In V) R k z, (∀ n ∈ ZFSet.omega, CloserLe V R k s (apply f n)) ∧
      ∀ ξ ∈ s, JointAdh V T R k E x ξ := by
  let D := ZFSet.sep (fun ξ ↦ (∀ n ∈ ZFSet.omega, Adh V R k (apply f n) (In k ξ)) ∧
    JointAdh V T R k E x ξ) (aleph1In V)
  have := trans hT.x_mem hx
  have hw := omega_mem (M := V)
  have hD : D ∈ V := sep_mem_of_definable
    (by zfdef [S.definable_adh, definable_jointAdh hT.toInternal S hE]) aleph1In_mem
  have ha : Adh V R k D (· ∈ z) := by
    refine (Tracked.adh_iff S ZFSet.sep_subset).mpr fun W hW ha ↦ ?_
    obtain ⟨ξ, hξ, hr, he, hw⟩ := exists_point S hT hx hE hf hfsub hfa h hW ha
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, hr, he⟩, hw⟩
  obtain ⟨s, hs, hsd, hsc, ha'⟩ := tight_points S hF hz hzu hD ZFSet.sep_subset ha
  exact ⟨s, (mem_closers aleph1In_mem).mpr ⟨hs, fun _ h ↦ ZFSet.sep_subset (hsd h), hsc, ha'⟩,
    fun _ hn _ hξ ↦ (ZFSet.mem_sep.mp (hsd hξ)).2.1 _ hn,
    fun _ hξ ↦ (ZFSet.mem_sep.mp (hsd hξ)).2.2⟩

end TopologyByExample.Forcing.Tracked.Descend
