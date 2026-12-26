/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Merge
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.OstaszewskiTrees.Reflect
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.TowerAutomorphisms.Amalgam
import TopologyByExample.Forcing.TowerAutomorphisms.Dense
import TopologyByExample.Forcing.TowerAutomorphisms.Pairs

/-!
# The iteration uses the tower forcing at every stage

A stage of a finite support iteration is used only if its iterand is forced to be a preorder with
the countable chain condition. By induction this holds for the tower forcing at every stage. The
argument is the same in every countable transitive model which contains the coding, so it also
applies to a generic extension of the ground model with the same iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel CccPrecaliber

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {η : ZFSet.{u}}

private theorem insert_mem_domain (B : Book N) (hη : η ∈ aleph2In N.carrier) {q b : ZFSet.{u}}
    (hq : q ∈ fsDomain N.carrier η) (hb : b ∈ aleph1In N.carrier) :
    insert (ZFSet.pair η b) q ∈ fsDomain N.carrier (insert η η) := by
  have hi := B.index_lt hη
  have hii := B.index_succ hη
  have hηq : η ∉ dom q := fun h ↦ ZFSet.mem_irrefl _ ((cond_spec hi hq).2.2.1 h)
  have h := Book.insert_le hη hq hb (Book.domain_mono hii hi
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hq) (by
      rw [restrict_of_mem hi hq fun _ h ↦ h]
      exact (B.poset hi).le_refl q hq) fun _ h ↦ (hηq h).elim
  exact ((mem_fsIterLe_iff (B.index_subset hii) (B.index_mem hii)).mp h).1

private theorem preorder (ok : D.Ok N.carrier) (ht : IsTower D B) (hη : η ∈ aleph2In N.carrier) :
    FSIsPreorder N.carrier η (fsIterLe N.carrier B.f η) (apply B.f η) := by
  refine (fsIter_isPreorder_iff N B.mem B.func (B.index_lt hη) (Book.name_mem hη)).mpr
    fun K hK ↦ ?_
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hr {a b : ZFSet.{u}} (ha : a ∈ aleph1In N.carrier) (hb : b ∈ aleph1In N.carrier) :=
    ht η hη K hK a ha b hb
  refine ⟨fun ξ hξ ↦ (hr hξ hξ).mpr (Rel.refl K η ξ), fun ξ hξ ↦ (hr hξ h0).mpr
    (Rel.top (ok.zero η hη).1 (ok.zero η hη).2), fun a b c hab hbc ↦ ?_⟩
  obtain ⟨ha, hb, -⟩ := mem_fsEvalRel.mp hab
  obtain ⟨-, hc, -⟩ := mem_fsEvalRel.mp hbc
  obtain ⟨n, hn⟩ := ok.stem η hη a ha
  exact (hr ha hc).mpr (((hr ha hb).mp hab).trans hn ((hr hb hc).mp hbc))

private theorem ccc (ok : D.Ok N.carrier) (ht : IsTower D B) (hη : η ∈ aleph2In N.carrier)
    (hg : ∀ γ ∈ η, B.Good γ) :
    FSIsCCC N.carrier η (fsIterLe N.carrier B.f η) (apply B.f η) := by
  intro g hgN p hp ⟨h1, h2⟩
  have hi := B.index_lt hη
  have hii := B.index_succ hη
  have hηM := B.index_mem hi
  have hηα : η ⊆ insert η η := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hO : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hP : fsDomain N.carrier η ∈ N.carrier := fsDomain_mem hηM
  have hQ : fsDomain N.carrier (insert η η) ∈ N.carrier := fsDomain_mem (B.index_mem hii)
  have hle : fsIterLe N.carrier B.f η ∈ N.carrier := (B.poset hi).le_mem
  have hF : apply B.f η ∈ N.carrier := trans fsNicePreorders_mem (Book.name_mem hη)
  have hgM := trans fsCntFuns_mem hgN
  have hpM : p ∈ N.carrier := trans hP hp
  have hgf := ((mem_funsIn aleph1In_mem (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp hgN).2
  have hFf := ((mem_funsIn (prod_mem aleph1In_mem aleph1In_mem)
    (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp (Book.name_mem (B := B) hη)).2
  obtain ⟨Q, hQd, hQn⟩ := definable_normal ok hii 0
  -- the relation between a normal condition and the member of the antichain below it
  let R (ξ q : ZFSet.{u}) : Prop := Q q ∧ ZFSet.pair (restrict q η) p ∈ fsIterLe N.carrier B.f η ∧
    (∀ s ∈ fsDomain N.carrier η, ZFSet.pair s (restrict q η) ∈ fsIterLe N.carrier B.f η →
      ∃ r ∈ fsDomain N.carrier η, ZFSet.pair r s ∈ fsIterLe N.carrier B.f η ∧
        ∃ X ∈ N.carrier, ZFSet.pair ξ X ∈ g ∧ ∃ t ∈ X, t ∈ fsDomain N.carrier η ∧
          ZFSet.pair r t ∈ fsIterLe N.carrier B.f η) ∧
    ∃ b ∈ aleph1In N.carrier, ZFSet.pair η b ∈ q ∧
      ∀ s ∈ fsDomain N.carrier η, ZFSet.pair s (restrict q η) ∈ fsIterLe N.carrier B.f η →
        ∃ r ∈ fsDomain N.carrier η, ZFSet.pair r s ∈ fsIterLe N.carrier B.f η ∧
          ∃ X ∈ N.carrier, ZFSet.pair (ZFSet.pair b ξ) X ∈ apply B.f η ∧
            ∃ t ∈ X, t ∈ fsDomain N.carrier η ∧ ZFSet.pair r t ∈ fsIterLe N.carrier B.f η
  have hR : Definable2 N.carrier R := by zfdef [hQd]
  have hRi {ξ q : ZFSet.{u}} (hξ : ξ ∈ aleph1In N.carrier)
      (hq : q ∈ fsDomain N.carrier (insert η η)) : R ξ q ↔
        (∃ n L, NormalAt D n L q) ∧ (B.poset hi).Le (restrict q η) p ∧
        FSInA (fsDomain N.carrier η) (fsIterLe N.carrier B.f η) g (restrict q η) ξ ∧ η ∈ dom q ∧
        FSNameMem (fsDomain N.carrier η) (fsIterLe N.carrier B.f η) (apply B.f η) (restrict q η)
          (apply q η) ξ := by
    obtain ⟨hqf, -, -, hqa⟩ := cond_spec hii hq
    refine and_congr ((hQn q hq).trans ⟨fun ⟨n, _, L, h⟩ ↦ ⟨n, L, h⟩,
      fun ⟨n, L, h⟩ ↦ ⟨n, n.zero_le, L, h⟩⟩) (and_congr Iff.rfl (and_congr ?_ ?_))
    · refine forall₂_congr fun s _ ↦ imp_congr_right fun _ ↦ exists_congr fun r ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨fun ⟨X, _, hX, h⟩ ↦ ?_, fun h ↦ ?_⟩
      · rwa [apply_eq_of_mem (isFunction_of_isFunc hgf) hX]
      · have h' := pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hξ)
        exact ⟨_, apply_mem hgM (trans hO hξ), h', h⟩
    · constructor
      · rintro ⟨b, hb, hbq, h⟩
        refine ⟨mem_dom.mpr ⟨b, hbq⟩, fun s hs hsq ↦ ?_⟩
        obtain ⟨r, hr, hrs, X, -, hX, h⟩ := h s hs hsq
        refine ⟨r, hr, hrs, ?_⟩
        rwa [apply_eq_of_mem hqf hbq, apply_eq_of_mem (isFunction_of_isFunc hFf) hX]
      · rintro ⟨hd, h⟩
        obtain ⟨hb, hbq⟩ := hqa η hd
        refine ⟨_, hb, hbq, fun s hs hsq ↦ ?_⟩
        obtain ⟨r, hr, hrs, h⟩ := h s hs hsq
        have h' := pair_apply_mem (isFunction_of_isFunc hFf)
          ((dom_eq_of_isFunc hFf).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hb, hξ⟩)
        exact ⟨r, hr, hrs, _, apply_mem hF (pair_mem (trans hO hb) (trans hO hξ)), h', h⟩
  -- the members of the antichain with such a condition are unbounded
  have hId : Definable1 N.carrier fun ξ ↦ ∃ q ∈ fsDomain N.carrier (insert η η), R ξ q := by
    zfdef [hR]
  have hI := sep_mem_of_definable hId hO
  set I := ZFSet.sep (fun ξ ↦ ∃ q ∈ fsDomain N.carrier (insert η η), R ξ q) (aleph1In N.carrier)
    with hIdef
  have hIu : ¬ IsCountableIn N.carrier I := by
    refine SubOstaszewski.not_isCountableIn_of_unbounded hI ZFSet.sep_subset fun γ hγ ↦ ?_
    obtain ⟨r, hr, hrp, ξ, hξ, hγξ, hrξ⟩ := h1 γ hγ p hp ((B.poset hi).le_refl p hp)
    obtain ⟨q, hq, hqr, -, b, hb, hrel, n, -, L, hn⟩ := exists_normal_top ok ht hη hg hr hξ 0
    have hηq : η ∉ dom q := fun h ↦ ZFSet.mem_irrefl _ ((cond_spec hi hq).2.2.1 h)
    have hqf := isFunction_insert_pair (b := b) (cond_spec hi hq).1 hηq
    have hqd := insert_mem_domain B hη hq hb
    have hqη : restrict (insert (ZFSet.pair η b) q) η = q := by
      refine ZFSet.ext fun z ↦ mem_restrict.trans ⟨fun ⟨h, x, hx, y, he⟩ ↦ ?_, fun hz ↦ ?_⟩
      · refine (ZFSet.mem_insert_iff.mp h).resolve_left fun h' ↦ ZFSet.mem_irrefl η ?_
        exact (ZFSet.pair_inj.mp (h'.symm.trans he)).1 ▸ hx
      · obtain ⟨x, y, rfl⟩ := (cond_spec hi hq).1.1 z hz
        exact ⟨ZFSet.mem_insert_of_mem _ hz, x,
          (cond_spec hi hq).2.2.1 (mem_dom.mpr ⟨y, hz⟩), y, rfl⟩
    refine ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, _, hqd, (hRi hξ hqd).mpr ⟨⟨n, L, hn⟩, ?_, ?_, ?_, ?_⟩⟩, hγξ⟩
    · rw [hqη]
      exact (B.poset hi).le_trans hqr hrp
    · rw [hqη]
      exact fun s hs hsq ↦ hrξ s hs ((B.poset hi).le_trans hsq hqr)
    · rw [dom_insert_pair]
      exact ZFSet.mem_insert _ _
    · rw [hqη, apply_eq_of_mem hqf (ZFSet.mem_insert _ _)]
      exact (fsNameMem_iff_forall_generic N B.mem B.func hi (Book.name_mem hη) hq hb hξ).mpr
        fun K hK hqK ↦ (ht η hη K hK _ hb _ hξ).mpr (hrel K hK hqK)
  obtain ⟨F, hFM, hFfun, hFR⟩ := exists_selector_of_definable hI hQ hR
    fun ξ hξ ↦ (ZFSet.mem_sep.mp hξ).2
  have hFi := isFunction_of_isFunc hFfun
  have hFq {ξ : ZFSet.{u}} (hξ : ξ ∈ I) : apply F ξ ∈ fsDomain N.carrier (insert η η) :=
    apply_mem_codomain hFfun hξ
  have hIO {ξ : ZFSet.{u}} (hξ : ξ ∈ I) : ξ ∈ aleph1In N.carrier := (ZFSet.mem_sep.mp hξ).1
  have hspec {ξ : ZFSet.{u}} (hξ : ξ ∈ I) := (hRi (hIO hξ) (hFq hξ)).mp (hFR ξ hξ)
  -- members of the antichain with compatible conditions are equal
  have heq {ξ ξ' t c : ZFSet.{u}} (hξ : ξ ∈ I) (hξ' : ξ' ∈ I) (ht' : t ∈ fsDomain N.carrier η)
      (hle₁ : (B.poset hi).Le t (restrict (apply F ξ) η))
      (hle₂ : (B.poset hi).Le t (restrict (apply F ξ') η)) (hc : c ∈ aleph1In N.carrier)
      (h : ∀ K, IsGeneric (B.poset hi) K → t ∈ K →
        Rel D K η c (apply (apply F ξ) η) ∧ Rel D K η c (apply (apply F ξ') η)) : ξ = ξ' := by
    by_contra hne
    obtain ⟨-, hp₁, hA₁, hd₁, hN₁⟩ := hspec hξ
    obtain ⟨-, hp₂, hA₂, hd₂, hN₂⟩ := hspec hξ'
    obtain ⟨n, hn⟩ := ok.stem η hη c hc
    have hname {x : ZFSet.{u}} (hx : x ∈ I) (hd : η ∈ dom (apply F x))
        (hle : (B.poset hi).Le t (restrict (apply F x) η))
        (hN : FSNameMem (fsDomain N.carrier η) (fsIterLe N.carrier B.f η) (apply B.f η)
          (restrict (apply F x) η) (apply (apply F x) η) x)
        (hr : ∀ K, IsGeneric (B.poset hi) K → t ∈ K → Rel D K η c (apply (apply F x) η)) :
        FSNameMem (fsDomain N.carrier η) (fsIterLe N.carrier B.f η) (apply B.f η) t c x := by
      have hrd := Book.restrict_mem_domain hii hi hηα (hFq hx)
      have hb := ((cond_spec hii (hFq hx)).2.2.2 η hd).1
      refine (fsNameMem_iff_forall_generic N B.mem B.func hi (Book.name_mem hη) ht' hc
        (hIO hx)).mpr fun K hK htK ↦ (ht η hη K hK _ hc _ (hIO hx)).mpr ((hr K hK htK).trans hn ?_)
      exact (ht η hη K hK _ hb _ (hIO hx)).mp ((fsNameMem_iff_forall_generic N B.mem B.func hi
        (Book.name_mem hη) hrd hb (hIO hx)).mp hN K hK (hK.upward htK hrd hle))
    exact h2 ξ (hIO hξ) ξ' (hIO hξ') hne t ht' ((B.poset hi).le_trans hle₁ hp₁)
      (fun s hs hst ↦ hA₁ s hs ((B.poset hi).le_trans hst hle₁))
      (fun s hs hst ↦ hA₂ s hs ((B.poset hi).le_trans hst hle₂)) t ht'
      ((B.poset hi).le_refl t ht') c hc
      ⟨hname hξ hd₁ hle₁ hN₁ fun K hK htK ↦ (h K hK htK).1,
        hname hξ' hd₂ hle₂ hN₂ fun K hK htK ↦ (h K hK htK).2⟩
  -- so the chosen conditions form an uncountable set, and two of them are compatible
  have hran {q : ZFSet.{u}} (hq : q ∈ ran F) : ∃ ξ ∈ I, apply F ξ = q := by
    obtain ⟨ξ, h⟩ := mem_ran.mp hq
    exact ⟨ξ, (ZFSet.pair_mem_prod.mp (hFfun.1 h)).1, apply_eq_of_mem hFi h⟩
  have hA := ran_mem hFM
  have hAd : ran F ⊆ fsDomain N.carrier (insert η η) := fun q hq ↦ by
    obtain ⟨ξ, hξ, rfl⟩ := hran hq
    exact hFq hξ
  have hAu : ¬ IsCountableIn N.carrier (ran F) := fun hc ↦ by
    refine hIu (isCountableIn_of_injective (R := fun q ξ ↦ ZFSet.pair ξ q ∈ F) hI hA hc (by zfdef)
      (fun ξ hξ ↦ ?_) fun q hq ξ hξ ξ' hξ' h h' ↦ ?_)
    · have h := pair_apply_mem hFi ((dom_eq_of_isFunc hFfun).symm ▸ hξ)
      exact ⟨_, mem_ran.mpr ⟨ξ, h⟩, h⟩
    · have e := apply_eq_of_mem hFi h
      have e' := apply_eq_of_mem hFi h'
      have hrd := Book.restrict_mem_domain hii hi hηα (hAd hq)
      refine heq hξ hξ' hrd (e.symm ▸ (B.poset hi).le_refl _ hrd)
        (e'.symm ▸ (B.poset hi).le_refl _ hrd)
        ((cond_spec hii (hAd hq)).2.2.2 η (e ▸ (hspec hξ).2.2.2.1)).1 fun K _ _ ↦ ?_
      rw [e, e']
      exact ⟨Rel.refl K η _, Rel.refl K η _⟩
  obtain ⟨q, hq, q', hq', hne, t, ht', hle₁, hle₂, c, hc, h⟩ := exists_pair ok ht hη hg hA hAd hAu
    fun q hq ↦ by
      obtain ⟨ξ, hξ, rfl⟩ := hran hq
      exact ⟨(hspec hξ).2.2.2.1, (hspec hξ).1⟩
  obtain ⟨ξ, hξ, rfl⟩ := hran hq
  obtain ⟨ξ', hξ', rfl⟩ := hran hq'
  exact hne (heq hξ hξ' ht' hle₁ hle₂ hc h ▸ rfl)

/-- Every stage of the iteration uses its tower forcing. -/
theorem good (ok : D.Ok N.carrier) (ht : IsTower D B) (hη : η ∈ aleph2In N.carrier) :
    B.Good η := by
  induction η using ZFSet.inductionOn with
  | _ η ih =>
  exact ⟨preorder ok ht hη, ccc ok ht hη fun γ hγ ↦
    ih γ hγ (isOrdinal_aleph2In.isTransitive _ hη hγ)⟩

end TopologyByExample.Forcing.Tower
