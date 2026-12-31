/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.FullTests
public import TopologyByExample.Forcing.OneSidedCoding.Tasks
public import TopologyByExample.Forcing.OstaszewskiFull.Steps
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks

/-!
# Full neighbourhood systems and one-sided coding

For a given test and finite front, collect all the finite sets put into a name
while deciding it for the assignments on the front. Their union passes the
same test. Thus every sufficiently late neighbourhood contains one such union.
The height needed works for every front of the current condition, so the
neighbourhood can be chosen before the fusion decides how many values to keep.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel PartitionForcing PPointLimit SubOstaszewski
open BoundedQSet (definable_free)

namespace Setting

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {B A e Y p r D Z E : ZFSet.{u}} {i : Bool}
  (S : Setting M.carrier B A e Y)

local notation "𝒞" => Cnd M.carrier B A e Y

/-- A condition keeping the front puts a subset of `G` into the family for
every assignment on that front. -/
private def Collects (C e D E r K G : ZFSet.{u}) : Prop :=
  ∃ t ∈ C, t ⊆ r ∧ Keeps e r t K ∧ ∀ s ∈ C, s ⊆ t → Total e s K →
    ∃ F ∈ D, F ⊆ G ∧ ZFSet.pair s F ∈ E

include S

private theorem exists_bound
    (hP : Q.P = 𝒞) (hle : ∀ s t, Q.Le s t ↔ s ∈ 𝒞 ∧ t ∈ 𝒞 ∧ s ⊆ t)
    (hZ : Z ∈ M.carrier) (hs : IsDenseSystemIn M.carrier Z) (hf : IsFullIn M.carrier Z)
    (hD : D ∈ M.carrier) (hDs : D ⊆ finSets M.carrier) (hi : IsKind M.carrier i D)
    (hE : IsFamily Q D E) (hl : FarFam M.carrier Z i Q D E) (hr : r ∈ 𝒞) :
    ∃ γ ∈ aleph1In M.carrier, ∀ a ∈ aleph1In M.carrier, γ ∈ a → ∀ n ∈ ZFSet.omega.{u},
      ∀ K ∈ ZFSet.omega.{u}, ∃ G ∈ finSets M.carrier, Collects 𝒞 e D E r K G ∧ Near Z a n G := by
  have hC := S.memC
  have hrV := trans hC hr
  have hEV := hE.mem
  have hfr := definable_free S.meme
  have hω := omega_mem (M := M.carrier)
  obtain ⟨W, -, hW, hWi, hDW⟩ := hi.exists_superset hDs
  obtain ⟨γ, hγ, h⟩ := hf.exists_bound_levels hs hZ (l₀ := 0)
    (R := fun K G ↦ G ⊆ W ∧ Collects 𝒞 e D E r K G)
    (by unfold Collects Keeps Total; zfdef [hfr]) hWi (fun _ _ h ↦ h.1) (by
      intro K _ c hc
      let σ := {G : ZFSet.{u} // G ∈ finSets M.carrier ∧ G ⊆ W ∧ Shuns M.carrier Z i c G}
      let _ : Preorder σ :=
        { le := fun a b ↦ a.val ⊆ b.val
          le_refl := fun _ _ h ↦ h
          le_trans := fun _ _ _ h k _ hz ↦ k (h hz) }
      have h0 : Shuns M.carrier Z i c ∅ :=
        shuns_of_forall fun x hx ↦ (ZFSet.notMem_empty x hx).elim
      obtain ⟨G, -, hG⟩ := S.decide_front (σ := σ)
        (Γ := fun G s ↦ ∃ F ∈ D, F ⊆ G.val ∧ ZFSet.pair s F ∈ E) (fun G s hs' _ ↦ by
          obtain ⟨t, _, hts, F, hF, hFc, htF⟩ := hl s (hP.symm ▸ hs') c hc
          obtain ⟨ht, -, hts⟩ := (hle _ _).mp hts
          refine ⟨⟨G.val ∪ F, union_mem_finSets G.property.1 (hDs hF), ?_, ?_⟩,
            fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx), t, ht, hts, F, hF,
              fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx), htF⟩
          · exact fun _ hx ↦ (ZFSet.mem_union.mp hx).elim (G.property.2.1 ·) (hDW _ hF ·)
          · refine shuns_of_forall fun x hx ↦ ?_
            rcases ZFSet.mem_union.mp hx with hx | hx
            · exact ⟨G.val, hx, G.property.2.2⟩
            · exact ⟨F, hx, hFc⟩)
        (fun G H s t ⟨F, hF, hFG, hsF⟩ hGH ht hts ↦
          ⟨F, hF, fun _ hx ↦ (show G.val ⊆ H.val from hGH) (hFG hx), hE.down hsF ((hle _ _).mpr
            ⟨ht, hP ▸ (ZFSet.pair_mem_prod.mp (hE.sub hsF)).1, hts⟩)⟩) hr K
        ⟨∅, empty_mem_finSets, ZFSet.empty_subset _, h0⟩
      exact ⟨G.val, G.property.1, ⟨G.property.2.1, hG⟩, G.property.2.2⟩)
  refine ⟨γ, hγ, fun a ha hγa n hn K hK ↦ ?_⟩
  obtain ⟨K, rfl⟩ := mem_omega_iff.mp hK
  obtain ⟨G, hG, ⟨-, hC⟩, hN⟩ := h K (Nat.zero_le _) a ha hγa n hn
  exact ⟨G, hG, hC, hN⟩

/-- One-sided coding keeps full systems of neighbourhoods. -/
theorem isFullIn_extend (hP : Q.P = 𝒞) (hle : ∀ s t, Q.Le s t ↔ s ∈ 𝒞 ∧ t ∈ 𝒞 ∧ s ⊆ t)
    (hZ : Z ∈ M.carrier) (hs : IsDenseSystemIn M.carrier Z) (hf : IsFullIn M.carrier Z)
    {H : Set ZFSet.{u}} (hH : IsGeneric Q H)
    (h1 : aleph1In (M.extend _ hH).carrier = aleph1In M.carrier) :
    IsFullIn (M.extend _ hH).carrier Z := by
  refine isFullIn_extend_of_tests hH h1 hZ fun i D hD hDs hi E hE hl p hp ↦ ?_
  rw [hP] at hp
  have hC := S.memC
  have hpV := trans hC hp
  have hW := aleph1In_mem (M := M.carrier)
  have hω := omega_mem (M := M.carrier)
  have hEV := hE.mem
  have hF := finSets_mem (N := M.carrier)
  have hfr := definable_free S.meme
  have hnb := definable_near hZ
  obtain ⟨c₀, hc₀, hstep⟩ := exists_stepCode hC S.memA S.memB S.meme
  obtain ⟨c₁, hc₁, hdec⟩ := exists_decideCode hC S.meme
  obtain ⟨c₂, hc₂, hbound⟩ := code_sections (V := M.carrier) (domains := [𝒞]) hW
    (by simp [hC]) (R := fun ν ↦ ∀ a ∈ aleph1In M.carrier, ν 0 ∈ a →
      ∀ n ∈ ZFSet.omega.{u}, ∀ K ∈ ZFSet.omega.{u}, ∃ G ∈ finSets M.carrier,
        Collects 𝒞 e D E (ν 1) K G ∧ Near Z a n G)
    (by unfold Collects Keeps Total; zfdef [hfr, hnb])
  obtain ⟨c₃, hc₃, hsec⟩ := code_sections (V := M.carrier)
    (domains := [aleph1In M.carrier, ZFSet.omega]) hC (by simp [hW, hω])
    (R := fun ν ↦ ∃ F ∈ D, Near Z (ν 1) (ν 2) F ∧ ZFSet.pair (ν 0) F ∈ E) (by zfdef [hnb])
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := M.carrier) (xs := [p, Z, c₀, c₁, c₂, c₃])
    (by simp [hpV, hZ, hc₀, hc₁, hc₂, hc₃])
  have hpN := hN p (by simp)
  replace hbound := hbound θ N hm (hN c₂ (by simp))
  replace hsec := hsec θ N hm (hN c₃ (by simp))
  obtain ⟨f, hfV, y, m, hym, hfy, β, hβ, hcl⟩ := hs.exists_list hZ hm.height_mem
  let R := ZFSet.pairSep (fun j s ↦ ∃ a ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega.{u},
    ZFSet.pair j (ZFSet.pair a n) ∈ f ∧ ∃ F ∈ D, Near Z a n F ∧ ZFSet.pair s F ∈ E)
    ZFSet.omega 𝒞
  have hR : R ∈ M.carrier := pairSep_mem (by zfdef [hnb]) hω hC
  obtain ⟨q, hq, hqp, hmeet⟩ := S.fusion_decided hm (hstep θ N hm (hN c₀ (by simp)))
    (hdec θ N hm (hN c₁ (by simp))) hR hp hpN (fun j r hrN hr _ ↦ by
      obtain ⟨γ, hγN, hγ⟩ := hm.pick (hbound [r] (.cons ⟨hrN, hr⟩ .nil)) (by
        obtain ⟨γ, hγ, h⟩ := S.exists_bound hP hle hZ hs hf hD hDs hi hE hl hr
        exact ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, h⟩⟩)
      obtain ⟨hγ1, hγ⟩ := ZFSet.mem_sep.mp hγ
      obtain ⟨a, haN, ha, hγa, n, hn, han⟩ := hs.exists_target hm (hN Z (by simp)) hγN hγ1
        (hym j).1 (hym j).2 (zfNat_mem_omega (m j))
      have hnN : n ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2
        ⟨p, hpN⟩ hn
      have hU : ZFSet.sep (fun s ↦ ∃ F ∈ D, Near Z a n F ∧ ZFSet.pair s F ∈ E) 𝒞 ∈ N :=
        hsec [a, n] (.cons ⟨haN, ha⟩ (.cons ⟨hnN, hn⟩ .nil))
      refine ⟨_, hU, ZFSet.sep_subset, fun s hs' ↦ ?_, fun K ↦ ?_⟩
      · obtain ⟨hs', F, hF, hFa, hFE⟩ := ZFSet.mem_sep.mp hs'
        exact pair_mem_pairSep.mpr ⟨zfNat_mem_omega j, hs', _, (hym j).1, _,
          zfNat_mem_omega (m j), (hfy j _).mpr rfl, F, hF, fun z hz ↦ han z (hFa z hz), hFE⟩
      · obtain ⟨G, -, ⟨t, ht, htr, htK, ht'⟩, hnear⟩ := hγ a ha hγa n hn _ (zfNat_mem_omega K)
        refine ⟨t, ht, htr, htK, fun s hs' hst hsK ↦ ?_⟩
        obtain ⟨F, hF, hFG, hFE⟩ := ht' s hs' hst hsK
        exact ZFSet.mem_sep.mpr ⟨hs', F, hF, fun z hz ↦ hnear z (hFG hz), hFE⟩)
  refine ⟨q, (hle _ _).mpr ⟨hq, hp, hqp⟩, β, hβ, fun a ha hβa n hn s _ hsq ↦ ?_⟩
  obtain ⟨j, hj⟩ := hcl a ha hβa n hn
  obtain ⟨hs', -, hsq⟩ := (hle _ _).mp hsq
  obtain ⟨t, ht, hts, htR⟩ := hmeet j s hs' hsq
  obtain ⟨-, -, b, -, k, -, hb, F, hF, hnear, hFE⟩ := pair_mem_pairSep.mp htR
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hfy j _).mp hb)
  exact ⟨t, hP.symm ▸ ht, (hle _ _).mpr ⟨ht, hs', hts⟩, F, hF, fun z hz ↦ hj z (hnear z hz), hFE⟩

end Setting

/-- Both the coding and thinning tasks keep full systems. -/
theorem supplies_task_keepsFull {M : CTM.{u}} (D : BoundedQSet.Ground M.carrier)
    {b : ZFSet.{u}} (hb : b ∈ M.carrier) : ProperIteration.Supplies (taskSpec D hb) KeepsFull :=
  supplies_task_of_code D hb (fun _ _ ↦ keepsFull_of_finitelyDecisive)
    fun N _ S _ hZ hs hf _ hH ↦ S.isFullIn_extend rfl (fun _ _ ↦ codePoset_le) hZ hs hf hH
      (proper_preserves_aleph1 N _ codePoset_isProper hH)

end TopologyByExample.Forcing.OneSidedCoding
