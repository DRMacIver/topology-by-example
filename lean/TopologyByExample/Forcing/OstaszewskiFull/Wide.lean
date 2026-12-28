/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Sections
public import TopologyByExample.Forcing.OstaszewskiFull.Basic
public import TopologyByExample.Forcing.PartitionForcing.Different.Poset
public import TopologyByExample.Forcing.Sequence.Subtrees
import TopologyByExample.Forcing.OstaszewskiFull.Unbounded
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks

/-!
# Forcing with wide trees keeps full systems

Let `N` be a countable elementary submodel, let `T` be a wide tree in `N`, and suppose that an
unbounded family of finite sets is named. For each finite set `E` we ask whether `T` has a wide
subtree in `N`, with prescribed splitting, whose parts above some finite level put members of the
family into `E`. The sets `E` with this property are unbounded, since a wide tree meets the
conditions which avoid given sets of the system at a finite level, and a finite union of members
which avoid them avoids them. So a full system has such a set near each late point, and a fusion
gives a wide tree which settles all late points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit PartitionForcing PartitionForcing.Different TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A D E S T : ZFSet.{u}} {k m : ℕ}

/-- The conditions which put a member of the family into `E`. -/
private noncomputable def Put (V : Set ZFSet.{u}) [TransitiveModel V] (A D E : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun a ↦ ∃ F ∈ A, F ⊆ E ∧ ZFSet.pair a F ∈ D) (widePoset V).P

private theorem mem_put {a : ZFSet.{u}} : a ∈ Put V A D E ↔
    IsWide V a ∧ ∃ F ∈ A, F ⊆ E ∧ ZFSet.pair a F ∈ D :=
  ZFSet.mem_sep.trans (and_congr_left fun _ ↦ widePoset_mem)

/-- Being a reduction to the conditions which put a member into `E`, as a formula. -/
private def PutRed (V : Set ZFSet.{u}) [TransitiveModel V] (A D E S m k : ZFSet.{u}) : Prop :=
  ∃ U ∈ (widePoset V).P, U ⊆ S ∧ (∀ t ∈ S, dom t ⊆ m → t ∈ U) ∧
    (∀ t ∈ U, m ⊆ dom t → HasInjectionIn V k (succs U t)) ∧
    ∃ h ∈ ZFSet.omega.{u}, ∀ t ∈ U, h ⊆ dom t → ∃ F ∈ A, F ⊆ E ∧ ZFSet.pair (subtreeAt U t) F ∈ D

private theorem putRed_iff (hS : IsWide V S) : PutRed V A D E S (zfNat m) (zfNat k) ↔
    ∃ U h, Reduced V (Put V A D E) S m k U h := by
  have hkV : zfNat.{u} k ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
  have hd {t} (ht : t ∈ S) : dom t ⊆ zfNat m ↔ lh t ≤ m := by
    rw [dom_eq (hS.seq ht)]
    exact zfNat_subset_iff
  constructor
  · rintro ⟨U, hU, h₁, h₂, h₃, h, hh, h₄⟩
    have hU := widePoset_mem.mp hU
    obtain ⟨h, rfl⟩ := mem_omega_iff.mp hh
    exact ⟨U, h, hU, h₁, fun t ht hl ↦ h₂ t ht ((hd ht).mpr hl), fun t ht hl ↦
      (inj_succs_iff hkV (size_zfNat k) hU ht).mp (h₃ t ht ((le_lh (hU.seq ht)).mpr hl)),
      fun t ht hl ↦ mem_put.mpr ⟨hU.cone ht, h₄ t ht ((le_lh (hU.seq ht)).mpr hl)⟩⟩
  · rintro ⟨U, h, hU⟩
    exact ⟨U, widePoset_mem.mpr hU.wide, hU.sub, fun t ht hl ↦ hU.low t ht ((hd ht).mp hl),
      fun t ht hl ↦ (inj_succs_iff hkV (size_zfNat k) hU.wide ht).mpr
        (hU.thick t ht ((le_lh (hU.wide.seq ht)).mp hl)), _, zfNat_mem_omega h, fun t ht hl ↦
          (mem_put.mp (hU.hit t ht ((le_lh (hU.wide.seq ht)).mp hl))).2⟩

/-- **The sets reached by reductions are unbounded.** -/
private theorem unbdd_putRed (hT : T ∈ V) (hA : A ∈ V) (hAs : A ⊆ finSets V)
    (hD : IsFamily (widePoset V) A D)
    (hl : ∀ r ∈ (widePoset V).P, ∀ c ∈ codes V, ∃ s ∈ (widePoset V).P, (widePoset V).Le s r ∧
      ∃ F ∈ A, Miss V T c F ∧ ZFSet.pair s F ∈ D) (hS : IsWide V S) (hk : 1 ≤ k)
    (hth : ∀ t ∈ S, m ≤ lh t → Splits (2 * k) S t) {c : ZFSet.{u}} (hc : c ∈ codes V) :
    ∃ E ∈ finSets V, (∃ U h, Reduced V (Put V A D E) S m k U h) ∧ Miss V T c E := by
  have hDV := hD.mem
  have hcV := TransitiveModel.trans codes_mem hc
  have hm := definable_miss hT
  let C := ZFSet.sep (fun a ↦ ∃ F ∈ A, Miss V T c F ∧ ZFSet.pair a F ∈ D) (widePoset V).P
  have hC : C ∈ V := sep_mem_of_definable (by zfdef [hm]) (widePoset V).P_mem
  obtain ⟨U, h, hU⟩ := exists_reduced hC hS hk hth fun R hR hRS n ↦ by
    obtain ⟨s, hs, hsR, F, hF, hcF, hsF⟩ := hl R (widePoset_mem.mpr hR) c hc
    obtain ⟨hsw, -, hsR⟩ := widePoset_le.mp hsR
    obtain ⟨t, ht, hlt, hg⟩ := good_of_mem (D := C) hsw (fun _ h ↦ hRS (hsR h))
      (fun b hb hbs ↦ ZFSet.mem_sep.mpr ⟨widePoset_mem.mpr hb, F, hF, hcF,
        hD.down hsF (widePoset_le.mpr ⟨hb, hsw, hbs⟩)⟩) k n
    exact ⟨t, hsR ht, hlt, hg⟩
  have hF t (ht : t ∈ U ∧ lh t = h) : ∃ F ∈ A, Miss V T c F ∧ ZFSet.pair (subtreeAt U t) F ∈ D :=
    (ZFSet.mem_sep.mp (hU.hit t ht.1 ht.2.ge)).2
  choose! F hFA hFc hFD using hF
  have hfin : {t | t ∈ U ∧ lh t = h}.Finite :=
    (finite_level h).subset fun t ht ↦ ⟨hU.wide.sub ht.1, ht.2⟩
  let E := ZFSet.sep (fun x ↦ ∃ t, (t ∈ U ∧ lh t = h) ∧ x ∈ F t) (aleph1In V)
  have hE {t} (ht : t ∈ U ∧ lh t = h) : F t ⊆ E := fun x hx ↦
    ZFSet.mem_sep.mpr ⟨(mem_finSets.mp (hAs (hFA t ht))).1 hx, t, ht, hx⟩
  refine ⟨E, mem_finSets.mpr ⟨ZFSet.sep_subset, ?_⟩, ⟨U, h, { hU with hit := fun t ht hlt ↦ ?_ }⟩,
    fun x hx ↦ ?_⟩
  · refine (hfin.biUnion fun t ht ↦ (mem_finSets.mp (hAs (hFA t ht))).2).subset fun x hx ↦ ?_
    obtain ⟨-, t, ht, hx⟩ := ZFSet.mem_sep.mp hx
    exact Set.mem_biUnion ht hx
  · obtain ⟨v, hv, hvt, hvl⟩ := exists_cut (hU.wide.seq ht) hlt
    have hvU := hU.wide.down t ht v hv hvt
    refine mem_put.mpr ⟨hU.wide.cone ht, F v, hFA v ⟨hvU, hvl⟩, hE ⟨hvU, hvl⟩, hD.down
      (hFD v ⟨hvU, hvl⟩) (widePoset_le.mpr ⟨hU.wide.cone ht, hU.wide.cone hvU, fun x hx ↦ ?_⟩)⟩
    obtain ⟨hx, hc⟩ := mem_subtreeAt.mp hx
    refine mem_subtreeAt.mpr ⟨hx, ?_⟩
    rcases hc with hc | hc
    · exact finSeqs_prefix_linear (hU.wide.seq hx) hv (hU.wide.seq ht) hc hvt
    · exact .inr fun _ h ↦ hc (hvt h)
  · obtain ⟨-, t, ht, hx⟩ := ZFSet.mem_sep.mp hx
    exact hFc t ht x hx

/-- **Forcing with wide trees keeps full systems.** -/
theorem isFullIn_of_wide {M : CTM.{u}} {G : Set ZFSet.{u}} (hT : T ∈ M.carrier)
    (h : IsDenseSystemIn M.carrier T) (hf : IsFullIn M.carrier T)
    (hG : IsGeneric (widePoset M.carrier) G)
    (h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier) :
    IsFullIn (M.extend _ hG).carrier T := by
  refine isFullIn_extend_of_one hG h1 hT fun A hA hAs _ D hD hl p hp ↦ ?_
  have hDV := hD.mem
  have hP := (widePoset M.carrier).P_mem
  have hω := omega_mem (M := M.carrier)
  have hW := aleph1In_mem (M := M.carrier)
  have hpV := TransitiveModel.trans hP hp
  obtain ⟨B, hB, hcB⟩ := code_sections (V := M.carrier)
    (domains := [(widePoset M.carrier).P, ZFSet.omega, ZFSet.omega]) finSets_mem
    (by simp [hP, hω]) (R := fun ν ↦ PutRed M.carrier A D (ν 0) (ν 1) (ν 2) (ν 3)) (by
      have hi := definable_hasInjectionIn (V := M.carrier)
      unfold PutRed
      zfdef [hi, DefTerm.succs (.var _) (.var _), DefTerm.subtreeAt (.var _) (.var _)])
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := M.carrier)
    [(widePoset M.carrier).P, D, A, T, p, B] (by simp [hP, hDV, hA, hT, hpV, hB])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hPK, hDK, hAK, hTK, hpK, hBK⟩ := hk
  replace hcB := hcB θ K hK hBK
  have hKV := hK.elem.1
  have hωK := hK.omega_mem hPK
  have hnK (n : ℕ) : zfNat.{u} n ∈ K :=
    hK.countable_subset hωK isCountableIn_omega (zfNat_mem_omega n)
  obtain ⟨e, he, x, m, hx, hxe, β, hβ, hcl⟩ := h.exists_list hT hK.height_mem
  have hn := definable_near hT
  let E := ZFSet.sep (fun z ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ s ∈ (widePoset M.carrier).P,
    z = ZFSet.pair j s ∧ ∃ y ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega.{u},
      ZFSet.pair j (ZFSet.pair y n) ∈ e ∧ ∃ F ∈ A, Near T y n F ∧ ZFSet.pair s F ∈ D)
        (ZFSet.prod ZFSet.omega (widePoset M.carrier).P)
  have hE : E ∈ M.carrier := sep_mem_of_definable (by zfdef [hn]) (prod_mem hω hP)
  have hmE {j : ℕ} {s : ZFSet.{u}} : ZFSet.pair (zfNat j) s ∈ E ↔ s ∈ (widePoset M.carrier).P ∧
      ∃ F ∈ A, Near T (x j) (zfNat (m j)) F ∧ ZFSet.pair s F ∈ D := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hs, F, hF, hxF, h⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, hs⟩, _, zfNat_mem_omega j, s, hs, rfl, x j,
        (hx j).1, _, zfNat_mem_omega (m j), (hxe j _).mpr rfl, F, hF, hxF, h⟩⟩
    rintro ⟨-, _, -, _, hs, he, y, -, n, -, hye, hF⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hxe j _).mp hye)
    exact ⟨hs, hF⟩
  obtain ⟨q, hq, B', -, hBE, -, hB'⟩ := exists_model_fusion hK hpK (widePoset_mem.mp hp) hE
    (fun j S hSK hS _ l k hk hth ↦ by
      have hY := hcB [S, zfNat l, zfNat k] (.cons ⟨hSK, widePoset_mem.mpr hS⟩
        (.cons ⟨hnK l, zfNat_mem_omega l⟩ (.cons ⟨hnK k, zfNat_mem_omega k⟩ .nil)))
      have hYl := hf.hasLimits h hT (hK.trans hY) ZFSet.sep_subset fun c hc ↦ by
        obtain ⟨F, hF, hFU, hcF⟩ := unbdd_putRed hT hA hAs hD hl hS hk hth hc
        exact ⟨F, ZFSet.mem_sep.mpr ⟨hF, (putRed_iff hS).mpr hFU⟩, hcF⟩
      obtain ⟨F, hF, hFK, hFx⟩ := h.reflect_family hK hTK hY hYl (hx j).1 (hx j).2
        (zfNat_mem_omega (m j))
      have hpK : Put M.carrier A D F ∈ K := hK.sep hPK (.bex 1 ((PureDelta0.subset 0 4).and
        (PureDelta0.pair_mem 1 0 3))) [A, D, F] (by simp [hAK, hDK, hFK]) fun _ _ ↦ Iff.rfl
      obtain ⟨U, hUK, h, hU⟩ := exists_reduced_model hK hPK hpK hSK hS
        ((putRed_iff hS).mp (ZFSet.mem_sep.mp hF).2)
      refine ⟨U, hUK, h, { hU with hit := fun t ht hl ↦ mem_sectionOf.mpr (hmE.mpr ?_) }⟩
      obtain ⟨hw, F', hF', hs, hD'⟩ := mem_put.mp (hU.hit t ht hl)
      exact ⟨widePoset_mem.mpr hw, F', hF', fun v hv ↦ hFx v (hs hv), hD'⟩)
  refine ⟨q, hq, β, hβ, fun a ha hβa n hn r hr hrq ↦ ?_⟩
  obtain ⟨j, hj⟩ := hcl a ha hβa n hn
  obtain ⟨s, hs, t, ht, htr, hts⟩ := (hB' j).2 r hrq
  obtain ⟨-, F, hF, hFx, hsF⟩ := hmE.mp (hBE hs)
  exact ⟨t, ht, htr, F, hF, fun v hv ↦ hj v (hFx v hv), hD.down hsF hts⟩

end TopologyByExample.Forcing.SubOstaszewski
