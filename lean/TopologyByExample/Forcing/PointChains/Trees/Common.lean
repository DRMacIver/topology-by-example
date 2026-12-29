/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Trees.Names
public import TopologyByExample.Forcing.NoNewReals.Widen

/-!
# Common names for tree conditions with codes

Start with common names for the full tree poset. In one extension take
the names of all codes for conditions above those values. This is a set
in the ground, and its defining comparisons hold in every suitable
extension by agreement on bounded formulas. Thin the common lower bound
in each such extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.SmallTrees.Parameters

open TransitiveModel PPointLimit TreePoset NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {Q : ∀ G (hG : IsGeneric P G), ForcingPoset (M.extend P hG).carrier}
  {β A L E C o θ θ' K N W : ZFSet.{u}}

private theorem upward (h : Parameters P Q A L E)
    (hn : NoNew P) (hK : Base P C θ K) (hN : Base P C θ' N) (hKN : K ∈ N)
    (hE : E ∈ K) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hW : W ∈ M.carrier) (hs : W ⊆ names P K) :
    ∃ U ∈ M.carrier, ∀ x, x ∈ U ↔ x ∈ names P K ∧ ∃ τ ∈ W,
      ∃ q ∈ val G A, ZFSet.pair (val G x) q ∈ val G E ∧ ZFSet.pair (val G τ) q ∈ val G L := by
  let V := (M.extend P hG).carrier
  have hsub : M.carrier ⊆ V := subset_genericExtension P hG.one_mem
  have hnm := names_mem hN hKN
  obtain ⟨f, hf, hff, hv⟩ := eval_table hN hKN hG
  have hfV : f ∈ V := trans (genericSubmodel_mem P hN.model.elem.1 hG) hf
  have he {x} (hx : x ∈ names P K) : apply f x = val G x :=
    apply_eq_of_mem hff ((hv x hx _).mpr rfl)
  let U := ZFSet.sep (fun x ↦ ∃ τ ∈ W, ∃ q ∈ val G A,
    ZFSet.pair (apply f x) q ∈ val G E ∧
      ZFSet.pair (apply f τ) q ∈ val G L) (names P K)
  have hu : U ∈ V := by
    have hA : val G A ∈ V := h.val_carrier G hG ▸ (treePoset V).P_mem
    have hL : val G L ∈ V := h.val_order G hG ▸ (treePoset V).le_mem
    have he : val G E ∈ V := ⟨E, hK.model.trans hE, h.codes, rfl⟩
    have hw := hsub hW
    exact sep_mem_of_definable (by zfdef) (hsub (hN.model.trans hnm))
  have hk : U ⊆ K := fun _ hx ↦ (mem_names.mp (ZFSet.sep_subset hx)).1
  refine ⟨U, hn G hG K hK.model.elem.1 U hu hk (isCountableIn_of_subset hu
    (hsub hK.model.elem.1) hk (HasInjectionIn.in_larger_model hK.model.elem.2.1 hsub)), ?_⟩
  intro x
  rw [ZFSet.mem_sep]
  exact and_congr_right fun hx ↦ exists_congr fun τ ↦ and_congr_right fun ht ↦ by
    rw [he hx, he (hs ht)]

/-- Transport common names along the thinning, using the two raw names
and the name of the relation as parameters. -/
theorem common (h : Parameters P Q A L E)
    (hm : ∀ θ K, Model M.carrier θ K → o ∈ K → β ∈ K → A ∈ K ∧ L ∈ K ∧ E ∈ K)
    (h1 : ∀ G (hG : IsGeneric P G), aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    CommonNamesWith P Q Eq (fun K ↦ o ∈ K ∧ β ∈ K) := by
  intro C _ θ θ' K N J g G₀ σ hb hn _ _ _ _ hK hN _ hKN _ _ hU hg h₀ _ hσ hσc
  obtain ⟨hA, hL, hE⟩ := hm _ _ hK.model hb.1 hb.2
  have hS : Setting P A := ⟨h.carrier, h.val_carrier, h1, hn⟩
  have hk : Base P A θ K := { hK with name_mem := hA }
  have hN' : Base P A θ' N :=
    { hN with name_mem := hN.model.countable_subset hKN hK.model.elem.2.1 hA }
  have hk₀ := hk.extend hS h₀.generic h₀.first
  have hA₀ := hk.conds_mem hS h₀.generic
  have hL₀ : (treePoset (M.extend P h₀.generic).carrier).le ∈ genericSubmodel P K G₀ :=
    (mem_genericSubmodel_iff P h₀.generic.one_mem).mpr ⟨L, hL, h.order, h.val_order _ _⟩
  have hE₀ : val G₀ E ∈ genericSubmodel P K G₀ :=
    (mem_genericSubmodel_iff P h₀.generic.one_mem).mpr ⟨E, hE, h.codes, rfl⟩
  have ht := h.thin G₀ h₀.generic
  obtain ⟨q, hqK, hq, hσq⟩ := ht.exists_raw hk₀ hA₀ hE₀ hσc
    ((mem_genericSubmodel_iff P h₀.generic.one_mem).mpr
      ⟨σ, (mem_names.mp hσ).1, (mem_names.mp hσ).2, rfl⟩)
  obtain ⟨π, hπ, hπn, rfl⟩ := (mem_genericSubmodel_iff P h₀.generic.one_mem).mp hqK
  obtain ⟨W, hW, hs, hπW, hw, hd, hl⟩ := exists_common hS hk hN' hKN hU hg h₀
    (mem_names.mpr ⟨hπ, hπn⟩) hq
  obtain ⟨U, hu, hu'⟩ := h.upward hn hK hN hKN hE h₀.generic hW hs
  refine ⟨U, hu, fun x hx ↦ ((hu' x).mp hx).1, (hu' σ).mpr ⟨hσ, π, hπW, ?_⟩,
    fun x hx ↦ ?_, fun D hD _ hdd ↦ ?_, fun G hG _ ↦ ?_⟩
  · rw [h.val_carrier _ h₀.generic, h.val_order _ h₀.generic]
    exact ⟨_, hq, hσq, ForcingPoset.Le.refl hq⟩
  · obtain ⟨-, _, -, _, -, hy, -⟩ := (hu' x).mp hx
    exact (ZFSet.pair_mem_prod.mp (ht.sub hy)).1
  · obtain ⟨τ, hτ, hv⟩ := hd _ (IsThinning.below_mem hk₀ hA₀ hL₀ hE₀ hD)
      ZFSet.sep_subset (ht.dense_below hdd)
    obtain ⟨d, hdK, hdD, x, hx, hdx, hle⟩ := IsThinning.below_witness hk₀ hA₀ hL₀ hE₀ hD hv
      ((mem_genericSubmodel_iff P h₀.generic.one_mem).mpr
        ⟨τ, (mem_names.mp (hs hτ)).1, (mem_names.mp (hs hτ)).2, rfl⟩)
    obtain ⟨μ, hμ, hμn, rfl⟩ := (mem_genericSubmodel_iff P h₀.generic.one_mem).mp hdK
    refine ⟨μ, (hu' μ).mpr ⟨mem_names.mpr ⟨hμ, hμn⟩, τ, hτ, ?_⟩, hdD⟩
    rw [h.val_carrier _ h₀.generic, h.val_order _ h₀.generic]
    exact ⟨x, hx, hdx, hle⟩
  · obtain ⟨r, hr, hrw⟩ := hl G hG
    have ht' := h.thin G hG.generic
    obtain ⟨d, y, hy, -, hstrong⟩ := ht'.thin r hr
    refine ⟨d, (ZFSet.pair_mem_prod.mp (ht'.sub hy)).1, fun x hx ↦ ?_⟩
    obtain ⟨hx', τ, hτ, hv⟩ := (hu' x).mp hx
    have h₁ : A ∈ names P K := mem_names.mpr ⟨hA, h.carrier⟩
    have h₂ : E ∈ names P K := mem_names.mpr ⟨hE, h.codes⟩
    have h₃ : L ∈ names P K := mem_names.mpr ⟨hL, h.order⟩
    have hv' : ∃ q ∈ val G A, ZFSet.pair (val G x) q ∈ val G E ∧
        ZFSet.pair (val G τ) q ∈ val G L :=
      (hK.transfer h₀.generic hG.generic (h₀.agree hG hg)
        (.bex 0 ((PureDelta0.pair_mem 2 0 3).and (.pair_mem 4 0 5)))
          [A, x, E, τ, L] (by simp [h₁, hx', h₂, hs hτ, h₃])).mp hv
    rw [h.val_order G hG.generic] at hv'
    obtain ⟨q, -, hxq, hτq⟩ := hv'
    have hτp := ForcingPoset.Le.mem_left (poset := treePoset _) hτq
    exact (ht'.le_iff _ _ _ _ hy hxq).mpr (hstrong _ _ hxq
      (ForcingPoset.Le.trans (le_iff.mpr ⟨hr, hτp, hrw τ hτ⟩) hτq))

end TopologyByExample.Forcing.PartitionForcing.SmallTrees.Parameters
