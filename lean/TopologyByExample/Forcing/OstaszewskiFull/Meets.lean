/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiFull.Usable
public import TopologyByExample.Forcing.PartitionForcing.Meeting
import TopologyByExample.Forcing.HitSystems.Common
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks

/-!
# Posets which meet dense subsets of countable elementary submodels keep systems with hits

Let `N` be a countable elementary submodel, and suppose that countably many sets of conditions in
`N`, each of them dense in the part of the poset in `N`, are predense below one condition, even if
the sequence of these sets does not belong to `N`. It is enough to have such a submodel
containing any prescribed finite list of parameters. Such posets keep systems with hits:
the conditions which put a member of a family into a neighbourhood of a point outside `N` are dense
in `N`, and countably many neighbourhoods suffice for all late points.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit PartitionForcing TreePoset

/-- **Posets which meet dense sets at suitable submodels keep systems with hits.** -/
theorem isHitIn_of_meeting {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {G : Set ZFSet.{u}} {T : ZFSet.{u}} {w : ℕ∞}
    (hP : ∀ xs : List ZFSet.{u}, (∀ x ∈ xs, x ∈ M.carrier) →
      ∃ θ K, Model M.carrier θ K ∧ (∀ x ∈ xs, x ∈ K) ∧
        (P.P ∈ K → P.le ∈ K → MeetingAt M.carrier P K))
    (hT : T ∈ M.carrier) (h : IsDenseSystemIn M.carrier T) (hf : IsHitIn w M.carrier T)
    (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    IsHitIn w (M.extend P hG).carrier T := by
  refine isHitIn_extend hG h1 hT fun A hA hAs hAm D hD p hp hl ↦
    exists_settledFam_of_late hA hD hp hl fun D hD hl ↦ ?_
  have hDV := hD.mem
  have hpV := TransitiveModel.trans P.P_mem hp
  obtain ⟨θ, K, hK, hk, hm⟩ := hP [P.P, P.le, D, A, T, p]
    (by simp [P.P_mem, P.le_mem, hDV, hA, hT, hpV])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hPK, hLK, hDK, hAK, hTK, hpK⟩ := hk
  have hKV := hK.elem.1
  have h1K := hK.aleph1 hPK
  obtain ⟨e, he, x, m, hx, hxe, β, hβ, hcl⟩ := h.exists_list hT hK.height_mem
  have hn := definable_near hT
  let E := ZFSet.sep (fun z ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ s ∈ P.P, z = ZFSet.pair j s ∧ s ∈ K ∧
    ∃ y ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair j (ZFSet.pair y n) ∈ e ∧
      ∃ F ∈ A, Near T y n F ∧ ZFSet.pair s F ∈ D) (ZFSet.prod ZFSet.omega P.P)
  have hP' := P.P_mem
  have hω := omega_mem (M := M.carrier)
  have hW := aleph1In_mem (M := M.carrier)
  have hE : E ∈ M.carrier := sep_mem_of_definable (by zfdef [hn]) (prod_mem hω P.P_mem)
  have hmE {j : ℕ} {s : ZFSet.{u}} : ZFSet.pair (zfNat j) s ∈ E ↔ s ∈ P.P ∧ s ∈ K ∧
      ∃ F ∈ A, Near T (x j) (zfNat (m j)) F ∧ ZFSet.pair s F ∈ D := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hs, hsK, F, hF, hxF, h⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, hs⟩, _, zfNat_mem_omega j, s, hs, rfl, hsK, x j,
        (hx j).1, _, zfNat_mem_omega (m j), (hxe j _).mpr rfl, F, hF, hxF, h⟩⟩
    rintro ⟨-, _, -, _, hs, he, hsK, y, -, n, -, hye, hF⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hxe j _).mp hye)
    exact ⟨hs, hsK, hF⟩
  obtain ⟨q, hq, hB⟩ := hm hPK hLK E hE (fun n a hz ↦ by
      obtain ⟨-, _, -, _, hs, he, hsK, -⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hsK, hs⟩) (fun j hj r hrK hr ↦ by
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    let Y := ZFSet.sep (fun F ↦ ∃ s ∈ P.P, ZFSet.pair s r ∈ P.le ∧ ZFSet.pair s F ∈ D) A
    have hY : Y ∈ K := hK.sep hAK (.bex 1 ((PureDelta0.pair_mem 0 3 4).and
      (PureDelta0.pair_mem 0 1 5))) [P.P, r, P.le, D] (by simp [hPK, hrK, hLK, hDK])
      fun _ _ ↦ Iff.rfl
    have hYl := hf Y (hK.trans hY) (fun F hF ↦ hAs (ZFSet.sep_subset hF))
      (hAm.mono ZFSet.sep_subset) fun c hc ↦ by
        obtain ⟨s, hs, hsr, F, hF, hcF, hsF⟩ := hl r hr r hr (.refl hr) c hc
        exact ⟨F, ZFSet.mem_sep.mpr ⟨hF, s, hs, hsr, hsF⟩, hcF⟩
    obtain ⟨F, hF, hFK, hFx⟩ := h.reflect_family hK hTK hY hYl (hx j).1 (hx j).2
      (zfNat_mem_omega (m j))
    obtain ⟨hFA, hF⟩ := ZFSet.mem_sep.mp hF
    obtain ⟨s, hsK, hs, hsr, hsF⟩ := hK.witness hPK (P := fun s ↦ ZFSet.pair s r ∈ P.le ∧
        ZFSet.pair s F ∈ D) ((PureDelta0.pair_mem 0 1 2).and (PureDelta0.pair_mem 0 3 4))
      [r, P.le, F, D] (by simp [hrK, hLK, hFK, hDK]) (fun _ _ ↦ Iff.rfl) hF
    exact ⟨s, hmE.mpr ⟨hs, hsK, F, hFA, hFx, hsF⟩, hsr⟩) p hpK hp
  refine ⟨q, hq, β, hβ, fun a ha hβa n hn r hr hrq ↦ ?_⟩
  obtain ⟨j, hj⟩ := hcl a ha hβa n hn
  obtain ⟨s, hs, t, ht, htr, hts⟩ := hB j r hrq
  obtain ⟨-, -, F, hF, hFx, hsF⟩ := hmE.mp hs
  exact ⟨t, ht, htr, F, hF, fun v hv ↦ hj v (hFx v hv), hD.down hsF hts⟩

/-- **Posets which meet dense sets keep full systems.** -/
theorem isFullIn_of_meetsDense {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {G : Set ZFSet.{u}} {T : ZFSet.{u}} (hP : Meeting M.carrier P) (hT : T ∈ M.carrier)
    (h : IsDenseSystemIn M.carrier T) (hf : IsFullIn M.carrier T) (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    IsFullIn (M.extend P hG).carrier T := by
  refine isHitIn_top.mp (isHitIn_of_meeting (fun xs hxs ↦ ?_)
    hT h (isHitIn_top.mpr hf) hG h1)
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := M.carrier) xs hxs
  exact ⟨θ, K, hK, hk, hP θ K hK⟩

end TopologyByExample.Forcing.SubOstaszewski
