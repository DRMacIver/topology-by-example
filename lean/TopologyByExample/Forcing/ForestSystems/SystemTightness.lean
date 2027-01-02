/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.Approximation
public import TopologyByExample.Forcing.ForestSystems.Reflecting
public import TopologyByExample.Forcing.ForestSystems.CopyTasks
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Proper.AlephOne

/-!
# Tight approximation systems and forcing with systems of nodes

For each label we give the fusion the same table of conditions and objects. The target
objects for that task are those approximating the label at the height of the submodel.
If a condition can put an object passing through this pair in the named family, the
copy hypothesis lets us strengthen the condition to put an approximating object there.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel Runs SubOstaszewski Approximation PPointLimit TreePoset
  CccPrecaliber FilterMiller PartitionForcing.Different

variable {M : CTM.{u}} {J O C L U T R : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- If objects passing through a label have incomparable copies approximating it, then
the extension by the systems of nodes has a good ordinal for every family of objects. -/
theorem isTight_sysPoset_of_copies (hT : IsThinTree M.carrier T R) (hne : ∃ x, x ∈ T)
    (h : IsApprox M.carrier J O C L U)
    (hc : ∃ l : List ZFSet.{u}, (∀ x ∈ l, x ∈ M.carrier) ∧
      ∀ θ K, Model M.carrier θ K → (∀ x ∈ l, x ∈ K) →
        ∀ o t, Tr U o (Model.height M.carrier K) t →
          HasCopies M.carrier T R O K (fun a ↦ Tr L a (Model.height M.carrier K) t) o)
    (hG : IsGeneric (sysPoset hT.mem hT.rel_mem) G) :
    IsTight (M.extend _ hG).carrier J O L U := by
  let P := sysPoset hT.mem hT.rel_mem
  refine isTight_extend h hG
    (proper_preserves_aleph1 M P (isProperIn_sysPoset hT hne) hG) fun D hD p hp ↦ ?_
  obtain ⟨l, hl, hcopies⟩ := hc
  obtain ⟨B, hB, hguide⟩ := exists_guide hT.mem hT.rel_mem h.obj_mem
  have hpV := TransitiveModel.trans P.P_mem hp
  have hDV := hD.mem
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := M.carrier) (B :: D :: p :: l)
    (by simpa [hB, hDV, hpV] using hl)
  have hg := hguide θ K hK (hk B (by simp))
  have hcK := hcopies θ K hK (fun x hx ↦ hk x (by simp [hx]))
  let δ := Model.height M.carrier K
  have hδV : δ ∈ M.carrier := TransitiveModel.trans aleph1In_mem hK.height_mem
  have hω := omega_mem (M := M.carrier)
  have hO := h.obj_mem
  have hJ := h.label_mem
  have hL := Approximation.definable_tr h.left_mem
  obtain ⟨i, hi, hin⟩ := h.label_countable
  let A := ZFSet.prod ZFSet.omega D
  have hA : A ∈ M.carrier := prod_mem hω hDV
  have sec (n : ℕ) : sectionOf A (zfNat n) = D := by
    ext z
    exact mem_sectionOf.trans (ZFSet.pair_mem_prod.trans (and_iff_right (zfNat_mem_omega n)))
  have down (n : ℕ) r o r' (hr : ZFSet.pair (zfNat n) (ZFSet.pair r o) ∈ A)
      (hr' : r' ∈ conds M.carrier T R) (hr'r : Below r' r) :
      ZFSet.pair (zfNat n) (ZFSet.pair r' o) ∈ A := by
    obtain ⟨hn, hro⟩ := ZFSet.pair_mem_prod.mp hr
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hD.down hro
      (sysPoset_le.mpr ⟨hr', (ZFSet.pair_mem_prod.mp (hD.sub hro)).1, hr'r⟩)⟩
  let S := ZFSet.pairSep (fun n o ↦ ∀ t ∈ J, ZFSet.pair t n ∈ i → Tr L o δ t) ZFSet.omega O
  have hS : S ∈ M.carrier := pairSep_mem (by zfdef [hL]) hω hO
  obtain ⟨q, hq, hqp, -, htask⟩ := exists_master hT hne hg hA
    (fun n ↦ (sec n).symm ▸ hk D (by simp)) (fun n ↦ by rw [sec]; exact hD.sub)
    down hS (hk p (by simp)) hp
  refine ⟨q, sysPoset_le.mpr ⟨hq, hp, hqp⟩, δ, hK.height_mem, fun t ht r hr ↦ ?_⟩
  by_cases hpass : ∃ s, P.Le s r ∧ ∃ o ∈ O, Tr U o δ t ∧ ZFSet.pair s o ∈ D
  · obtain ⟨s, hsr, o, -, ho, hso⟩ := hpass
    obtain ⟨n, hn, -⟩ := hin.1.2 t ht
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hin.1.1 hn)).2
    have hcopy : HasCopies M.carrier T R O K (fun a ↦ ZFSet.pair (zfNat n) a ∈ S) o := by
      intro X hX hXs ρ hρ hρK
      obtain ⟨a, b, hab, habK, ha, hb⟩ := hcK o t ho X hX hXs ρ hρ hρK
      refine ⟨a, b, hab, habK, pair_mem_sep₂.mpr ⟨zfNat_mem_omega n,
        (ZFSet.pair_mem_prod.mp (hXs hab)).1, fun t' ht' hn' ↦ ?_⟩, hb⟩
      exact hin.2 t ht t' ht' _ (zfNat_mem_omega n) hn hn' ▸ ha
    obtain ⟨H, -, hH, hc⟩ := htask n
    obtain ⟨g, hg, a, ha, has, hag⟩ := hc s hsr.mem_left (sysPoset_le.mp (hsr.trans hr)).2.2
      o (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hso⟩) hcopy
    obtain ⟨-, hgC, o', -, ho'S, hgo'⟩ := hH g hg
    obtain ⟨-, ho', happ⟩ := pair_mem_sep₂.mp ho'S
    exact ⟨a, (sysPoset_le.mpr ⟨ha, hsr.mem_left, has⟩).trans hsr, .inl ⟨o', ho',
      happ t ht hn, hD.down (ZFSet.pair_mem_prod.mp hgo').2 (sysPoset_le.mpr ⟨ha, hgC, hag⟩)⟩⟩
  · exact ⟨r, .refl hr.mem_left, .inr fun s hs o ho hu hso ↦ hpass ⟨s, hs, o, ho, hu, hso⟩⟩

/-- At every base ordinal the sequences of nodes are tight after the tree step. -/
theorem IsCopyData.isTight_sysPoset {S b : ZFSet.{u}} (h : IsCopyData M.carrier S T R)
    (hne : ∃ x, x ∈ T) (hb : b ∈ aleph1In M.carrier)
    (hG : IsGeneric (sysPoset h.tree.mem h.tree.rel_mem) G) :
    IsTight (M.extend _ hG).carrier (finSeqs ZFSet.omega)
      (objects M.carrier S b) (lefts M.carrier S b) (rights M.carrier S b) :=
  isTight_sysPoset_of_copies h.tree hne
    (isApprox h.nodes.mem (TransitiveModel.trans aleph1In_mem hb) h.nodes.coherent)
    (h.exists_hasCopies hb) hG

assert_standard_axioms IsCopyData.isTight_sysPoset

end TopologyByExample.Forcing.CompactLSpaces
