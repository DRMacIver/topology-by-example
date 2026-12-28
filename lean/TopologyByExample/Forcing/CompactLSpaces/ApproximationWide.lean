/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.Approximation
public import TopologyByExample.Forcing.Model.Sections
public import TopologyByExample.Forcing.PartitionForcing.Different.Poset
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# Forcing with wide trees keeps approximation systems tight

Let `K` be a countable elementary submodel of height `δ`, let `S` be a wide tree in `K` and let `B`
name a set of objects. For a node `w` of `S` let `E(w)` be the set of the objects which are put into
the set by subtrees of `S` with stem `w` and prescribed splitting. As `S` is countable, one ordinal
`β` of `K` is good for all the sets `E(w)`. Then the trees which decide a label at `β` are reached
from `S` at a finite level. A fusion gives a wide tree which settles `δ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Approximation

open TransitiveModel PPointLimit PartitionForcing PartitionForcing.Different TreePoset Runs
open SubOstaszewski

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J O C L R B S K θ t w o : ZFSet.{u}} {k m : ℕ}

/-- The pairs `(w, o)` such that a subtree of `S` with stem `w` and splitting `k` puts `o` into the
set named by `B`, as a formula. -/
private def Puts (V : Set ZFSet.{u}) [TransitiveModel V] (O B S k z : ZFSet.{u}) : Prop :=
  ∃ w ∈ full.{u}, ∃ o ∈ O, z = ZFSet.pair w o ∧ ∃ r ∈ (widePoset V).P, r ⊆ S ∧ w ∈ r ∧
    (∀ v ∈ r, v ⊆ w ∨ w ⊆ v) ∧ (∀ v ∈ r, w ⊆ v → HasInjectionIn V k (succs r v)) ∧
      ZFSet.pair r o ∈ B

private noncomputable def puts (V : Set ZFSet.{u}) [TransitiveModel V] (O B S k : ZFSet.{u}) :
    ZFSet.{u} := ZFSet.sep (Puts V O B S k) (ZFSet.prod full.{u} O)

private theorem mem_puts : ZFSet.pair w o ∈ puts V O B S (zfNat k) ↔ w ∈ full.{u} ∧ o ∈ O ∧
    ∃ r, IsWide V r ∧ r ⊆ S ∧ w ∈ r ∧ (∀ v ∈ r, v ⊆ w ∨ w ⊆ v) ∧
      (∀ v ∈ r, w ⊆ v → Splits k r v) ∧ ZFSet.pair r o ∈ B := by
  have hkV : zfNat.{u} k ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
  refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
  · rintro ⟨-, _, hw, _, ho, he, r, hr, h₁, h₂, h₃, h₄, h₅⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hr := widePoset_mem.mp hr
    exact ⟨hw, ho, r, hr, h₁, h₂, h₃, fun v hv hw ↦
      (inj_succs_iff hkV (size_zfNat k) hr hv).mp (h₄ v hv hw), h₅⟩
  · rintro ⟨hw, ho, r, hr, h₁, h₂, h₃, h₄, h₅⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hw, ho⟩, w, hw, o, ho, rfl, r, widePoset_mem.mpr hr, h₁, h₂,
      h₃, fun v hv hw ↦ (inj_succs_iff hkV (size_zfNat k) hr hv).mpr (h₄ v hv hw), h₅⟩

/-- **A reduction in the submodel.** A wide tree of a countable elementary submodel of height `δ`
has a wide subtree in the submodel, with prescribed splitting, whose parts above some finite level
decide `(δ, t)`. -/
private theorem exists_step (h : IsApprox V J O C L R) (hf : IsTight V J O L R)
    (hB : IsFamily (widePoset V) O B) (hK : Model V θ K)
    (hs : ∀ x ∈ [(widePoset V).P, B, J, O, C, L, R], x ∈ K) (hSK : S ∈ K) (hS : IsWide V S)
    (hU : puts V O B S (zfNat k) ∈ K) (hk : 1 ≤ k)
    (hth : ∀ t ∈ S, m ≤ lh t → Splits (2 * k) S t) (ht : t ∈ J) :
    ∃ U ∈ K, ∃ n, IsWide V U ∧ U ⊆ S ∧ (∀ t ∈ S, lh t ≤ m → t ∈ U) ∧
      (∀ t ∈ U, m ≤ lh t → Splits k U t) ∧
        ∀ v ∈ U, n ≤ lh v → Decides (widePoset V) O L R B (Model.height V K) t (subtreeAt U v) := by
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hs
  obtain ⟨hP, hBK, hJ, hO, hC, hL, hR⟩ := hs
  set W := puts V O B S (zfNat k)
  have hδ := hK.height_mem
  -- one ordinal of the submodel is good for all nodes
  have hex : ∃ β ∈ aleph1In V, ∀ w ∈ S, ∀ t ∈ J, (∃ o ∈ O, ZFSet.pair w o ∈ W ∧ Tr R o β t) →
      ∃ o ∈ O, ZFSet.pair w o ∈ W ∧ Tr L o β t := by
    refine ⟨_, hδ, fun w hw t ht ⟨o, ho, howW, hoR⟩ ↦ ?_⟩
    have hE := hK.section_mem hO hU (node_mem hK hS hSK hw)
    obtain ⟨o', ho', -, h'⟩ := h.reflect hK hJ hO hC hL hR hE ZFSet.sep_subset
      (hf _ (hK.trans hE) ZFSet.sep_subset) ht ⟨o, ZFSet.mem_sep.mpr ⟨ho, howW⟩, hoR⟩
    exact ⟨o', (ZFSet.mem_sep.mp ho').1, (ZFSet.mem_sep.mp ho').2, h'⟩
  obtain ⟨β, hβK, hβ, hg⟩ := hK.witness (hK.aleph1 hP) (P := fun β ↦ ∀ w ∈ S, ∀ t ∈ J,
      (∃ o ∈ O, ZFSet.pair w o ∈ W ∧ Tr R o β t) → ∃ o ∈ O, ZFSet.pair w o ∈ W ∧ Tr L o β t)
    (.ball 1 (.ball 3 ((PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
      (delta0_tr 9 0 3 1))).imp (.bex 5 ((PureDelta0.pair_mem 2 0 7).and
        (delta0_tr 8 0 3 1)))))) [S, J, O, W, L, R]
    (by simp [hSK, hJ, hO, hU, hL, hR]) (fun _ _ ↦ Iff.rfl) hex
  obtain ⟨t', ht', hR', hL'⟩ := h.restrict _ hδ β (mem_height hβK hβ) t ht
  have ht'K : t' ∈ K := hK.countable_subset hJ h.label_countable ht'
  have hP' {a} : a ∈ (widePoset V).P ↔ IsWide V a := widePoset_mem
  -- the trees which decide the label at this ordinal
  let D := ZFSet.sep (fun s ↦ (∃ o ∈ O, Tr L o β t' ∧ ZFSet.pair s o ∈ B) ∨
    ∀ r ∈ (widePoset V).P, r ⊆ s → ∀ o ∈ O, Tr R o β t' → ZFSet.pair r o ∉ B) (widePoset V).P
  have hD : D ∈ K := hK.sep hP ((PureDelta0.bex 1 ((delta0_tr 4 0 6 7).and
    (PureDelta0.pair_mem 1 0 5))).or (.ball 2 ((PureDelta0.subset 0 1).imp (.ball 2
      ((delta0_tr 9 0 7 8).imp (PureDelta0.pair_mem 1 0 6).not)))))
    [O, (widePoset V).P, L, B, β, t', R] (by simp [hO, hP, hL, hBK, hβK, ht'K, hR])
    fun _ _ ↦ Iff.rfl
  obtain ⟨U, hUK, n, hU⟩ := exists_reduced_model hK hP hD hSK hS (m := m) (k := k) <|
    exists_reduced (hK.trans hD) hS hk hth fun a ha haS n ↦ by
      by_cases hp : ∃ r ∈ (widePoset V).P, r ⊆ a ∧ ∃ o ∈ O, Tr R o β t' ∧ ZFSet.pair r o ∈ B
      · obtain ⟨r, hr, hra, o, ho, hoR, hro⟩ := hp
        have hr := widePoset_mem.mp hr
        obtain ⟨l, hl⟩ := hr.wide k
        obtain ⟨s, hs⟩ := hr.ne
        obtain ⟨w, hw, -, hlw⟩ := hr.exists_above hs (n := max (lh s) (max l n))
          (le_max_left _ _)
        have hrw := hr.cone hw
        have hrS : r ⊆ S := fun _ h ↦ haS (hra h)
        obtain ⟨o', ho', hoW, hoL⟩ := hg w (hrS hw) t' ht' ⟨o, ho, mem_puts.mpr
          ⟨hr.sub hw, ho, _, hrw, fun _ h ↦ hrS (subtreeAt_subset h),
          mem_subtreeAt.mpr ⟨hw, .inl fun _ h ↦ h⟩,
            fun v hv ↦ (mem_subtreeAt.mp hv).2, fun v hv hwv ↦ by
              have := lh_mono (hr.seq hw) (hrw.seq hv) hwv
              rw [Splits, succs_cone hwv]
              exact hl v (subtreeAt_subset hv) (by omega),
            hB.down hro (widePoset_le.mpr ⟨hrw, hr, subtreeAt_subset⟩)⟩, hoR⟩
        obtain ⟨-, -, r', hr', h₁, h₂, h₃, h₄, h₅⟩ := mem_puts.mp hoW
        exact ⟨w, hra hw, by omega, r', 0, hr', h₁, h₂, h₃, h₄, fun v hv _ ↦
          ZFSet.mem_sep.mpr ⟨hP'.mpr (hr'.cone hv), .inl ⟨o', ho', hoL,
            hB.down h₅ (widePoset_le.mpr ⟨hr'.cone hv, hr', subtreeAt_subset⟩)⟩⟩⟩
      · exact good_of_mem ha haS (fun b hb hba ↦ ZFSet.mem_sep.mpr ⟨hP'.mpr hb,
          .inr fun r hr hrb o ho hoR hro ↦
            hp ⟨r, hr, fun _ h ↦ hba (hrb h), o, ho, hoR, hro⟩⟩) k n
  refine ⟨U, hUK, n, hU.wide, hU.sub, hU.low, hU.thick, fun v hv hl ↦ ?_⟩
  obtain ⟨-, h'⟩ := ZFSet.mem_sep.mp (hU.hit v hv hl)
  exact h'.imp (fun ⟨o, ho, h₁, h₂⟩ ↦ ⟨o, ho, hL' o ho h₁, h₂⟩) fun h r hr o ho hoR ↦
    h r hr.mem_left (widePoset_le.mp hr).2.2 o ho (hR' o ho hoR)

/-- **Forcing with wide trees keeps systems tight.** -/
theorem isTight_of_wide {M : CTM.{u}} {G : Set ZFSet.{u}} (h : IsApprox M.carrier J O C L R)
    (hf : IsTight M.carrier J O L R) (hG : IsGeneric (widePoset M.carrier) G)
    (h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier) :
    IsTight (M.extend _ hG).carrier J O L R := by
  refine isTight_extend h hG h1 fun B hB p hp ↦ ?_
  have hBV := hB.mem
  have hP := (widePoset M.carrier).P_mem
  have hle := definable_le (widePoset M.carrier)
  have hω := omega_mem (M := M.carrier)
  have hW := aleph1In_mem (M := M.carrier)
  have hpV := TransitiveModel.trans hP hp
  have hJ := h.label_mem
  have hO := h.obj_mem
  have hL := definable_tr h.left_mem
  have hR := definable_tr h.right_mem
  obtain ⟨T, hT, hcT⟩ := code_sections (V := M.carrier) (A := ZFSet.prod full.{u} O)
    (domains := [(widePoset M.carrier).P, ZFSet.omega]) (prod_mem full_mem hO)
    (by simp [hP, hω]) (R := fun ν ↦ Puts M.carrier O B (ν 1) (ν 2) (ν 0)) (by
      have hi := definable_hasInjectionIn (V := M.carrier)
      have hF := full_mem (V := M.carrier)
      unfold Puts
      zfdef [hi, DefTerm.succs (.var _) (.var _)])
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := M.carrier)
    [(widePoset M.carrier).P, B, J, O, C, L, R, p, T] (by
      simp [hP, hBV, hJ, hO, h.list_mem, h.left_mem, h.right_mem, hpV, hT])
  have hk' : ∀ x ∈ [(widePoset M.carrier).P, B, J, O, C, L, R], x ∈ K := fun x hx ↦ hk x (by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx ⊢
    tauto)
  have hPK := hk _ (by simp : (widePoset M.carrier).P ∈ _)
  have hpK := hk p (by simp)
  replace hcT := hcT θ K hK (hk T (by simp))
  have hnK (n : ℕ) : zfNat.{u} n ∈ K :=
    hK.countable_subset (hK.omega_mem hPK) isCountableIn_omega (zfNat_mem_omega n)
  have hδ := hK.height_mem
  have hstep (S : ZFSet.{u}) (hSK : S ∈ K) (hS : IsWide M.carrier S) (k m : ℕ) (hk : 1 ≤ k) hth
      (t : ZFSet.{u}) (ht : t ∈ J) := exists_step (k := k) (m := m) h hf hB hK hk' hSK hS
    (hcT [S, zfNat k] (.cons ⟨hSK, widePoset_mem.mpr hS⟩
      (.cons ⟨hnK k, zfNat_mem_omega k⟩ .nil))) hk hth ht
  set δ := Model.height M.carrier K
  have hδV := TransitiveModel.trans hW hδ
  obtain ⟨i, hi, hin⟩ := h.label_countable
  -- the condition `s` decides the label with number `n`
  have hd {t s : ZFSet.{u}} : Decides (widePoset M.carrier) O L R B δ t s ↔
      ((∃ o ∈ O, Tr L o δ t ∧ ZFSet.pair s o ∈ B) ∨ ∀ r ∈ (widePoset M.carrier).P,
        (widePoset M.carrier).Le r s → ∀ o ∈ O, Tr R o δ t → ZFSet.pair r o ∉ B) :=
    or_congr_right ⟨fun h r _ ↦ h r, fun h r hr ↦ h r hr.mem_left hr⟩
  let E := ZFSet.pairSep (fun n s ↦ ∀ t ∈ J, ZFSet.pair t n ∈ i →
    ((∃ o ∈ O, Tr L o δ t ∧ ZFSet.pair s o ∈ B) ∨ ∀ r ∈ (widePoset M.carrier).P,
      (widePoset M.carrier).Le r s → ∀ o ∈ O, Tr R o δ t → ZFSet.pair r o ∉ B))
    ZFSet.omega (widePoset M.carrier).P
  have hE : E ∈ M.carrier := pairSep_mem (by zfdef [hle, hL, hR]) hω hP
  have hmE {n : ℕ} {s : ZFSet.{u}} : ZFSet.pair (zfNat n) s ∈ E ↔ s ∈ (widePoset M.carrier).P ∧
      ∀ t ∈ J, ZFSet.pair t (zfNat n) ∈ i → Decides (widePoset M.carrier) O L R B δ t s := by
    simp only [hd]
    refine ⟨fun h ↦ ?_, fun ⟨hs, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, s, hs, rfl, h⟩⟩
    obtain ⟨_, -, _, hs, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hs, h⟩
  obtain ⟨q, hq, A, -, hAE, -, hA⟩ := exists_model_fusion hK hpK (widePoset_mem.mp hp) hE
    (fun n S hSK hS _ m k hk hth ↦ by
      by_cases ht : ∃ t ∈ J, ZFSet.pair t (zfNat n) ∈ i
      · obtain ⟨t, ht, htn⟩ := ht
        obtain ⟨U, hUK, l, hU, h₁, h₂, h₃, h₄⟩ := hstep S hSK hS k m hk hth t ht
        refine ⟨U, hUK, l, hU, h₁, h₂, h₃, fun v hv hl ↦ mem_sectionOf.mpr (hmE.mpr
          ⟨widePoset_mem.mpr (hU.cone hv), fun t' ht' htn' ↦ ?_⟩)⟩
        exact hin.2 t ht t' ht' _ (zfNat_mem_omega n) htn htn' ▸ h₄ v hv hl
      · exact ⟨S, hSK, 0, hS, fun _ h ↦ h, fun _ h _ ↦ h, fun t ht hl ↦
          le_trans (by exact_mod_cast (by omega : k ≤ 2 * k)) (hth t ht hl), fun v hv _ ↦
            mem_sectionOf.mpr (hmE.mpr ⟨widePoset_mem.mpr (hS.cone hv), fun t ht' htn ↦
              (ht ⟨t, ht', htn⟩).elim⟩)⟩)
  refine ⟨q, hq, δ, hδ, fun t ht r hr ↦ ?_⟩
  obtain ⟨n, hn, -⟩ := hin.1.2 t ht
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hin.1.1 hn)).2
  obtain ⟨a, ha, s, -, hsr, hsa⟩ := (hA n).2 r hr
  exact ⟨s, hsr, ((hmE.mp (hAE ha)).2 t ht hn).mono hB hsa⟩

end TopologyByExample.Forcing.Approximation
