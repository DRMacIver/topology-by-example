/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Common
import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Reflecting pure extensions into a countable submodel

For a fixed stem and tree or reservoir, suppose all the neighbourhoods of all
sufficiently late points admit a pure extension meeting a given requirement.
In a countable elementary submodel containing the tables of these extensions
one can find such an extension for each neighbourhood of a point at or above
the height of the submodel. We first reflect the uncountable set of points
whose neighbourhoods can be treated, then the choice of a pure extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I J P T : ZFSet.{u}}
  {R L H : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The extension indexed by `Y` of the pair `(t,X)` meets the demand `H` at `(x,n)`.
For Laver forcing `Y` is the new tree. For Mathias forcing it is the new reservoir. -/
@[expose] def Responds (P : ZFSet.{u}) (R L H : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (t X Y x n : ZFSet.{u}) : Prop :=
  R t X Y ∧ ∃ q ∈ P, L t Y q ∧ H x n q

/-- If all neighbourhoods at all late points admit responses, we can choose
responses inside an elementary submodel for points from its height onwards. -/
theorem exists_response_tables (h : IsDenseSystemIn V T) (hI : I ∈ V) (hJ : J ∈ V) (hP : P ∈ V)
    (hR : Definable3 V R) (hL : Definable3 V L) (hH : Definable3 V H)
    (hwider : ∀ {x n y m q}, H x n q →
      (∀ z ∈ aleph1In V, Nb T x n z → Nb T y m z) → H y m q) :
    ∃ B ∈ V, ∃ C ∈ V, ∀ {θ K}, Model V θ K → T ∈ K → J ∈ K → B ∈ K → C ∈ K →
      ∀ {t X}, t ∈ I → X ∈ J → t ∈ K → X ∈ K →
        (∃ β ∈ aleph1In V, ∀ x ∈ aleph1In V, β ∈ x → ∀ n ∈ ZFSet.omega.{u},
          ∃ Y ∈ J, Responds P R L H t X Y x n) →
        ∀ a ∈ aleph1In V, a ∉ Model.height V K → ∀ n ∈ ZFSet.omega.{u},
          ∃ Y ∈ K, Y ∈ J ∧ Responds P R L H t X Y a n := by
  have hW := aleph1In_mem (M := V)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  let B := ZFSet.pairSep (fun v Y ↦ ∃ t ∈ I, ∃ X ∈ J, ∃ x ∈ aleph1In V, ∃ n ∈ ZFSet.omega.{u},
    v = ZFSet.pair (ZFSet.pair t X) (ZFSet.pair x n) ∧ Responds P R L H t X Y x n)
      (ZFSet.prod (ZFSet.prod I J) (ZFSet.prod (aleph1In V) ZFSet.omega)) J
  have hB : B ∈ V := pairSep_mem (by unfold Responds; zfdef [hR, hL, hH])
    (prod_mem (prod_mem hI hJ) (prod_mem hW hw)) hJ
  have hBm {t X x n Y : ZFSet.{u}} (ht : t ∈ I) (hX : X ∈ J) (hx : x ∈ aleph1In V)
      (hn : n ∈ ZFSet.omega.{u}) (hY : Y ∈ J) :
      ZFSet.pair (ZFSet.pair (ZFSet.pair t X) (ZFSet.pair x n)) Y ∈ B ↔
        Responds P R L H t X Y x n := by
    refine pair_mem_pairSep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hX⟩, ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩⟩,
      hY, t, ht, X, hX, x, hx, n, hn, rfl, h⟩⟩
    rintro ⟨-, -, t', -, X', -, x', -, n', -, he, hr⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
    exact hr
  let C := ZFSet.pairSep (fun v x ↦ ∀ n ∈ ZFSet.omega.{u}, ∃ Y ∈ J,
    ZFSet.pair (ZFSet.pair v (ZFSet.pair x n)) Y ∈ B) (ZFSet.prod I J) (aleph1In V)
  have hC : C ∈ V := pairSep_mem (by zfdef) (prod_mem hI hJ) hW
  refine ⟨B, hB, C, hC, ?_⟩
  rintro θ K hK hTK hJK hBK hCK t X ht hX htK hXK ⟨β, hβ, hl⟩ a ha haK n hn
  let Z := ZFSet.sep (fun x ↦ ZFSet.pair (ZFSet.pair t X) x ∈ C) (aleph1In V)
  have hp := hK.pair htK hXK
  have hZ : Z ∈ K := hK.sep (hK.aleph1 hTK) (PureDelta0.pair_mem 1 0 2)
    [ZFSet.pair t X, C] (by simp [hp, hCK]) fun _ _ ↦ Iff.rfl
  have htZ (x) (hx : x ∈ aleph1In V) (hβx : β ∈ x) : x ∈ Z := by
    refine ZFSet.mem_sep.mpr ⟨hx, pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hX⟩,
      hx, fun m hm ↦ ?_⟩⟩
    obtain ⟨Y, hY, hr⟩ := hl x hx hβx m hm
    exact ⟨Y, hY, (hBm ht hX hx hm hY).mpr hr⟩
  have hZc : ¬ IsCountableIn V Z :=
    not_isCountableIn_of_unbounded (hK.trans hZ) ZFSet.sep_subset fun b hb ↦ by
      obtain ⟨γ, hγ, hβγ, hbγ⟩ := exists_mem_aleph1In_above hβ hb
      exact ⟨γ, htZ γ hγ hβγ, hbγ⟩
  obtain ⟨x, hx, hxK, hax⟩ := h.reflect hK hTK hZ ZFSet.sep_subset hZc ha haK hn
  obtain ⟨hx, hxc⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m, hm⟩ := h.exists_nb_subset hax
  have hmK := hK.countable_subset (hK.omega_mem hTK) isCountableIn_omega (zfNat_mem_omega m)
  obtain ⟨Y, hYK, hY, hYB⟩ := hK.witness hJK (PureDelta0.pair_mem 1 0 2)
    [ZFSet.pair (ZFSet.pair t X) (ZFSet.pair x (zfNat m)), B]
    (by simp [hK.pair hp (hK.pair hxK hmK), hBK]) (fun _ _ ↦ Iff.rfl)
    ((pair_mem_pairSep.mp hxc).2.2 _ (zfNat_mem_omega m))
  obtain ⟨hr, q, hq, hl, hH⟩ := (hBm ht hX hx (zfNat_mem_omega m) hY).mp hYB
  exact ⟨Y, hYK, hY, hr, q, hq, hl, hwider hH fun z _ ↦ hm z⟩

variable {A D q r x n y m F : ZFSet.{u}} {Q : ForcingPoset V}

/-- Below every stronger condition some member meeting the test `H x n`
can be put into the family named by `D`. -/
@[expose] def ForcesHit (Q : ForcingPoset V) (A D : ZFSet.{u})
    (H : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (x n q : ZFSet.{u}) : Prop :=
  ∀ r ∈ Q.P, Q.Le r q → ∃ s ∈ Q.P, Q.Le s r ∧ ∃ F ∈ A, H x n F ∧ ZFSet.pair s F ∈ D

theorem definable_forcesHit (Q : ForcingPoset V) (hA : A ∈ V) (hD : D ∈ V)
    (hH : Definable3 V H) : Definable3 V (ForcesHit Q A D H) := by
  have hp := Q.P_mem
  have hl := definable_le Q
  unfold ForcesHit
  zfdef [hl, hH]

theorem ForcesHit.mono (h : ForcesHit Q A D H x n q) (hr : Q.Le r q) : ForcesHit Q A D H x n r :=
  fun _ hw hwr ↦ h _ hw (hwr.trans hr)

theorem ForcesHit.wide (h : ForcesHit Q A D H x n q) (hw : ∀ F ∈ A, H x n F → H y m F) :
    ForcesHit Q A D H y m q := fun r hr hrq ↦ by
  obtain ⟨s, hs, hsr, F, hF, hxF, hsF⟩ := h r hr hrq
  exact ⟨s, hs, hsr, F, hF, hw F hF hxF, hsF⟩

theorem ForcesHit.of_mem (hD : IsFamily Q A D) (hF : F ∈ A) (hq : ZFSet.pair q F ∈ D)
    (h : H x n F) : ForcesHit Q A D H x n q :=
  fun r hr hrq ↦ ⟨r, hr, .refl hr, F, hF, h, hD.down hq hrq⟩

/-- Conditions that have already put a suitable member into the family. -/
@[expose] noncomputable def putters (Q : ForcingPoset V) (A D : ZFSet.{u})
    (H : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (x n : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s ↦ ∃ F ∈ A, H x n F ∧ ZFSet.pair s F ∈ D) Q.P

theorem putters_mem (Q : ForcingPoset V) (hA : A ∈ V) (hD : D ∈ V) (hH : Definable3 V H)
    (hx : x ∈ V) (hn : n ∈ V) : putters Q A D H x n ∈ V :=
  sep_mem_of_definable (by zfdef [hH]) Q.P_mem

theorem ForcesHit.predense (h : ForcesHit Q A D H x n q) :
    IsPredenseBelow Q (putters Q A D H x n) q :=
  fun r hr ↦ by
    obtain ⟨s, hs, hsr, h⟩ := h r hr.mem_left hr
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, h⟩, s, hs, hsr, .refl hs⟩

theorem ForcesHit.of_predense (hD : IsFamily Q A D)
    (h : IsPredenseBelow Q (putters Q A D H x n) q) : ForcesHit Q A D H x n q := fun r _ hr ↦ by
  obtain ⟨a, ha, s, hs, hsr, hsa⟩ := h r hr
  obtain ⟨-, F, hF, hxF, haF⟩ := ZFSet.mem_sep.mp ha
  exact ⟨s, hs, hsr, F, hF, hxF, hD.down haF hsa⟩

/-- If unboundedly many points have responses at all their neighbourhoods,
then all sufficiently late points do. -/
theorem IsHitIn.late_of_responses (hf : IsHitIn 1 V T) (h : IsDenseSystemIn V T)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 V P)
    (hwider : ∀ {x n y m}, P x n → (∀ z, Nb T x n z → Nb T y m z) → P y m)
    (hu : ∀ c ∈ codes V, ∃ x ∈ aleph1In V, ¬ Cov V T c x ∧ ∀ n ∈ ZFSet.omega.{u}, P x n) :
    ∃ β ∈ aleph1In V, ∀ a ∈ aleph1In V, β ∈ a → ∀ n ∈ ZFSet.omega.{u}, P a n := by
  have hw := omega_mem (M := V)
  obtain ⟨β, hβ, hl⟩ := hf.hasLimits_singles
    (P := fun x ↦ ∀ n ∈ ZFSet.omega.{u}, P x n) (singles_mem (by zfdef [hP])) hu
  refine ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
  obtain ⟨F, hF, hFn⟩ := hl a ha hβa n hn
  obtain ⟨-, x, -, ⟨hx, -⟩, hxp⟩ := ZFSet.mem_sep.mp hF
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m, hm⟩ := h.exists_nb_subset (hFn x hx)
  exact hwider (hxp _ (zfNat_mem_omega m)) hm

end TopologyByExample.Forcing.SubOstaszewski
