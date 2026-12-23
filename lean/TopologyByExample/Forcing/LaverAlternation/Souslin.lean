/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LaverModel
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
import TopologyByExample.Forcing.CreatureQSet.Souslin
import TopologyByExample.Forcing.Laver.Souslin
import TopologyByExample.Forcing.LaverHitting.Elementary
import TopologyByExample.Forcing.LaverHitting.Fusion
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.SouslinIterate
import TopologyByExample.Forcing.PPoint.LimitDense
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperPreservation.Decided

/-!
# Laver forcing preserves Souslin trees

Let `N` be a countable elementary submodel and let `W` be a Laver tree in `N`. For each node of a
Souslin tree there are a larger node `x` and a Laver tree with the same stem as `W` which forces `x`
into a named dense upward closed set. The nodes `x` with this property include all nodes above a
level in `N`. So the nodes at the level `N ∩ ω₁` can be treated one after another by a fusion of
trees in `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverAlternation

open TransitiveModel PPointLimit PartitionForcing PartitionForcing.Different

variable {T p E : ZFSet.{u}}

/-- Some node above a given one is forced into a dense upward closed set by a tree with the same
stem. -/
private theorem exists_pure {V : Set ZFSet.{u}} [TransitiveModel V] {W x : ZFSet.{u}} (hT : T ∈ V)
    (hTS : IsBinarySouslinTreeIn V T) (hE : Marks (laverPoset V) W T E)
    (hW : W ∈ (laverPoset V).P) (hx : x ∈ T) : ∃ y ∈ T, x ⊆ y ∧ ∃ q, LaverLeAt V (zfNat 0) q W ∧
      ∀ r ∈ (laverPoset V).P, (laverPoset V).Le r q → ∃ d ∈ (laverPoset V).P,
        ZFSet.pair d y ∈ E ∧ (laverPoset V).Compat r d := by
  let := laverTreeIteration.{u}
  obtain ⟨y, hy, hxy, q, hq, C, -, -, hC, hp⟩ := laver_souslinDecides.decide (N := V) 0 hT hTS
    (p := W) (D := E) hW hE.mem (fun r hr x hx ↦ by
      obtain ⟨t, ht, y, hy, hxy, h⟩ := hE.dense r hr x hx
      exact ⟨t, y, ht, hy, hxy, h⟩) (fun r y z h hyz hz ↦ hE.up _ _ _ hz h hyz) hx
  refine ⟨y, hy, hxy, q, hq, fun r _ hr ↦ ?_⟩
  obtain ⟨d, hd, h⟩ := hp r hr
  exact ⟨d, (hE.sub _ _ (hC d hd)).1, hC d hd, h⟩

private theorem exists_bounded (M : CTM.{u}) (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) (hE₀ : Marks (laverPoset M.carrier) p T E)
    (hp : p ∈ (laverPoset M.carrier).P) : ∃ q, (laverPoset M.carrier).Le q p ∧
      ∃ γ ∈ aleph1In M.carrier, Bounded (laverPoset M.carrier) T E q γ := by
  set Q := laverPoset M.carrier with hQ
  have hP := Q.P_mem
  have hpV : p ∈ M.carrier := trans hP hp
  have h1M := aleph1In_mem (M := M.carrier)
  have hle := definable_le Q
  have hco : Definable2 M.carrier Q.Compat := (Q.delta0_compat 0 1).toDefinable
  have hlv := definable3_laverLevel (M := M.carrier)
  obtain ⟨E', hE, hEE⟩ := hE₀.exists_extend hT
  have hEm := (hE ∅).mem
  have h0 := trans (M := M.carrier) omega_mem (zfNat_mem_omega 0)
  -- the condition `q` below `W` with the same stem forces `x` into the named set
  let R (q W x : ZFSet.{u}) : Prop :=
    (zfNat 0 ∈ ZFSet.omega.{u} ∧ LaverLeAt M.carrier (zfNat 0) q W) ∧ ∀ r ∈ Q.P, Q.Le r q →
      ∃ d ∈ Q.P, ZFSet.pair d x ∈ E' ∧ Q.Compat r d
  have hR : Definable3 M.carrier R := by zfdef [hle, hco, hlv]
  have hRup {q W x y} (h : R q W x) (hy : y ∈ T) (hxy : x ⊆ y) : R q W y := ⟨h.1, fun r hr hrq ↦ by
    obtain ⟨d, hd, h, hc⟩ := h.2 r hr hrq
    exact ⟨d, hd, (hE ∅).up _ _ _ hy h hxy, hc⟩⟩
  obtain ⟨C, hC, hnodes⟩ := exists_nodeList M hT hTS
  obtain ⟨A, hA, hcA⟩ := code_sections (V := M.carrier) (domains := [Q.P]) h1M
    (by simp [hP]) (R := fun ν ↦ ∀ x ∈ T, ν 0 ⊆ dom x → ∃ q ∈ Q.P, R q (ν 1) x) (by zfdef [hR])
  obtain ⟨B, hB, hcB⟩ := code_sections (V := M.carrier) (domains := [Q.P, T]) hP
    (by simp [hP, hT]) (R := fun ν ↦ R (ν 0) (ν 1) (ν 2)) (by zfdef [hR])
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := M.carrier) (xs := [Q.P, Q.le, p, C, A, B]) (by
    simp [hP, Q.le_mem, hpV, hC, hA, hB])
  obtain ⟨δ, e, hL⟩ := hnodes θ N hm (hN C (by simp))
  replace hcA := hcA θ N hm (hN A (by simp))
  replace hcB := hcB θ N hm (hN B (by simp))
  have hctx : LaverHitting.Context M.carrier θ N :=
    ⟨hm.mem, hm.regular, hm.omega, hm.elem, hN Q.P (by simp), hN Q.le (by simp)⟩
  have he := hL.mem
  have hef := isFunction_of_isFunc hL.func
  have heT (i : ℕ) := apply_mem_codomain hL.func (zfNat_mem_omega i)
  have hent (i : ℕ) : ZFSet.pair (zfNat i) (apply e (zfNat i)) ∈ e :=
    pair_apply_mem hef ((dom_eq_of_isFunc hL.func).symm ▸ zfNat_mem_omega i)
  -- the sets of conditions which put the nodes of the list into the named set
  let D (i : ZFSet.{u}) := ZFSet.sep (fun s ↦ ∃ x ∈ T, ZFSet.pair i x ∈ e ∧ ZFSet.pair s x ∈ E') Q.P
  have hDi (i : ℕ) {s} : s ∈ D (zfNat i) ↔ s ∈ Q.P ∧ ZFSet.pair s (apply e (zfNat i)) ∈ E' := by
    refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨_, heT i, hent i, h⟩⟩)
    rintro ⟨x, -, hx, h⟩
    exact apply_eq_of_mem hef hx ▸ h
  let F := ZFSet.sep (fun X ↦ ∃ i ∈ ZFSet.omega.{u}, ∀ s ∈ Q.P, s ∈ X ↔
    ∃ x ∈ T, ZFSet.pair i x ∈ e ∧ ZFSet.pair s x ∈ E') (powersetIn M.carrier Q.P)
  have hPP := powersetIn_mem hP
  have hF : F ∈ M.carrier := sep_mem_of_definable (by zfdef) hPP
  have hsub {X} (h : X ∈ F) : X ⊆ Q.P := ((mem_powersetIn hP).mp (ZFSet.mem_sep.mp h).1).2
  have hDF (i : ℕ) : D (zfNat i) ∈ F := by
    have hiM := trans (M := M.carrier) omega_mem (zfNat_mem_omega i)
    exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn hP).mpr ⟨sep_mem_of_definable (by zfdef) hP,
      ZFSet.sep_subset⟩, _, zfNat_mem_omega i, fun s hs ↦ ZFSet.mem_sep.trans (and_iff_right hs)⟩
  have hc : IsCountableIn M.carrier F := by
    refine ProperPreservation.hasInjectionIn_of_determined hF omega_mem (R := fun X i ↦
      ∀ s ∈ Q.P, s ∈ X ↔ ∃ x ∈ T, ZFSet.pair i x ∈ e ∧ ZFSet.pair s x ∈ E') (by zfdef)
      (fun X hX ↦ (ZFSet.mem_sep.mp hX).2) fun X hX X' hX' i _ h h' ↦ ZFSet.ext fun s ↦ ?_
    exact ⟨fun hs ↦ (h' s (hsub hX hs)).mpr ((h s (hsub hX hs)).mp hs),
      fun hs ↦ (h s (hsub hX' hs)).mpr ((h' s (hsub hX' hs)).mp hs)⟩
  obtain ⟨q, hqp, hq⟩ := LaverHitting.fusion (mem_laverP.mp hp) (hN p (by simp)) hm.elem.1
    hctx.cones hF hc fun X hX W hWN hW w hw ↦ by
      obtain ⟨-, i, hi, hXi⟩ := ZFSet.mem_sep.mp hX
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      have hWP : W ∈ Q.P := mem_laverP.mpr hW
      have hWM := hm.trans hWN
      obtain ⟨γ, hγN, hγ⟩ := hm.pick (hcA [W] (.cons ⟨hWN, hWP⟩ .nil)) (by
        obtain ⟨γ, hγ, h⟩ := hTS.exists_level hT (P := fun x ↦ ∃ q ∈ Q.P, R q W x)
          (by zfdef [hR]) (fun y _ z hz hyz ⟨q, hq, h⟩ ↦ ⟨q, hq, hRup h hz hyz⟩) (fun x hx ↦ by
            obtain ⟨y, hy, hxy, q, hq, h⟩ := exists_pure hT hTS (hE W) hWP hx
            exact ⟨y, hy, hxy, q, mem_laverP.mpr hq.1, ⟨zfNat_mem_omega 0, hq⟩, h⟩)
        exact ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, h⟩⟩)
      obtain ⟨hγ1, hγ⟩ := ZFSet.mem_sep.mp hγ
      obtain ⟨a, haN, haT, hae, hγa⟩ := hL.low γ hγN hγ1 i
      obtain ⟨q, hq, h⟩ := hγ a haT hγa
      obtain ⟨q, hqN, h⟩ := hm.pick (hcB [W, a] (.cons ⟨hWN, hWP⟩ (.cons ⟨haN, haT⟩ .nil)))
        ⟨q, ZFSet.mem_sep.mpr ⟨hq, h⟩⟩
      have hqR : R q W a := (ZFSet.mem_sep.mp h).2
      obtain ⟨⟨-, h1⟩, h2⟩ := hRup hqR (heT i) hae
      obtain ⟨hqT, hWT, hqW, s, hs, hsq, -⟩ := h1
      obtain rfl := hs.unique hWT.2.1 hw
      refine ⟨q, laverPoset_le_iff.mpr ⟨hqT, hWT, hqW⟩, hsq, .of_mem (ZFSet.mem_sep.mpr
        ⟨hqN, fun r hr ↦ ?_⟩)⟩
      obtain ⟨d, hd, hdE, hrd⟩ := h2 r hr.mem_left hr
      exact ⟨d, (hXi d hd).mpr ⟨_, heT i, hent i, hdE⟩, hrd⟩
  refine ⟨q, hqp, δ, hL.level, hL.bounded hE₀ fun i s hs ↦ ?_⟩
  obtain ⟨d, hd, v, hv, hvs, hvd⟩ := hq _ (hDF i) s hs
  exact ⟨v, hvs, hEE _ _ ((hvs.trans hs).trans hqp) ((hE ∅).down _ _ _ ((hDi i).mp hd).2 hvd)⟩

/-- **Laver forcing preserves Souslin trees.** -/
theorem preservesSouslin_laver (N : CTM.{u}) : PreservesSouslin N (laverPoset N.carrier) :=
  fun _ hH _ hT hTS ↦ souslin_of_bounded N hH hT hTS
    (proper_preserves_aleph1 N _ ProperIteration.isPicIn_laver.proper hH)
    fun _ _ hE hp ↦ exists_bounded N hT hTS hE hp

end TopologyByExample.Forcing.LaverAlternation
