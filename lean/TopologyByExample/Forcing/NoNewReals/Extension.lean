/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Fusion

/-!
# Extension of generic conditions for chains of submodels

Let `T` be an internal chain of submodels, and let `q` be a condition of the stage `a` which is
local at the stage `b` and whose restriction to `b` is generic for all members of `T`. Then `q`
has an extension with the same restriction to `b` which is generic at the stage `a` for all
members of `T`. This is proved by induction on `a` from the case of a single step of the
iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {θ T T' N K X a b c o p q r s t v w x y z D b' N' : ZFSet.{u}}

/-- Extensions to the stage `a` exist for the chain `T`. The set `X` contains the parameters. -/
@[expose] def Extends (S : CSIterSpec M κ) (X a b T : ZFSet.{u}) : Prop :=
  (∀ N ∈ T, X ⊆ N ∧ a ∈ N ∧ b ∈ N) → ∀ q, (∀ N ∈ T, Loc S a q N b) → q ∈ (full S).P →
    dom q ⊆ a → (∀ N ∈ T, GenAt S b N (restrict q b)) →
      ∃ r, (full S).Le r q ∧ restrict r b = restrict q b ∧ dom r ⊆ a ∧ ∀ N ∈ T, GenAt S a N r

/-- Genericity below a predense set of generic conditions. -/
theorem genAt_of_predense (ha : a ∈ insert κ κ) (hq : q ∈ (full S).P) (hqa : dom q ⊆ a)
    (h : ∀ v, (full S).Le v q → ∃ e, GenAt S a K e ∧ ∃ w, (full S).Le w v ∧ (full S).Le w e) :
    GenAt S a K q := by
  refine genAt_of_dense ha hq hqa fun v hv _ ↦ ?_
  obtain ⟨e, he, w, hwv, hwe⟩ := h v hv
  refine ⟨w, hwv, he.mono ?_ dom_restrict_subset⟩
  have := restrict_le ha hwe
  rwa [restrict_self (spec_of he.1).2.1 he.2.1] at this

/-- The set of conditions generic for all members of a chain belongs to a submodel. -/
theorem generics_mem (hN : Model M.carrier θ N) (hP : (full S).P ∈ N) (hle : (full S).le ∈ N)
    (ha : a ∈ insert κ κ) (haN : a ∈ N) (hT : T ∈ N) :
    ZFSet.sep (fun x ↦ dom x ⊆ a ∧ ∀ K ∈ T, GenAt S a K x) (full S).P ∈ N := by
  have hR := (pureDelta0_dom_subset.{u} 0 1).and (PureDelta0.ball 2 (.ball 0
    (pureDelta0_meets.{u} 5 6 3 1 0 2)))
  have := hN.sep hP hR [a, T, (full S).P, (full S).le] (by simp [haN, hT, hP, hle])
    fun x _ ↦ Iff.rfl
  convert this using 1
  ext x
  rw [ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun hx ↦ and_congr_right fun hxa ↦ forall₂_congr fun K _ ↦ ?_
  have := genAt_restrict_iff (N := K) ha hx
  rwa [restrict_self (spec_of hx).2.1 hxa] at this

/-- Reflection from a member of the chain to a later one makes the condition generic for the
members of the chain before the later one. -/
theorem exists_state_reflect (ho : TopName S o) (hT : IsChain M.carrier θ T)
    (hX : ∀ N ∈ T, X ⊆ N ∧ a ∈ N) (hP : (full S).P ∈ X) (hle : (full S).le ∈ X)
    (ha : a ∈ insert κ κ) (hN' : N' ∈ T) (hNN : N ∈ N')
    (hih : Extends S X a b (ZFSet.sep (fun K ↦ K = N ∨ N ∈ K) (T ∩ N')))
    (h : State S T a q b N) : ∃ q', (full S).Le q' q ∧ restrict q' b = restrict q b ∧
      Loc S a q' N' b ∧ ∀ K ∈ T, K ∈ N' → GenAt S a K q' := by
  obtain ⟨hN, hba, hbN, hL, hgb, hga⟩ := h
  have hb : b ∈ insert κ κ := ZFSet.mem_insert_of_mem _ (stage_subset S ha hba)
  have hbs : b ⊆ a := (csIter_isOrdinal S ha).isTransitive _ hba
  have hm := hT.model N' hN'
  have hsub := hT.subset hN hN' hNN
  have hPN := (hX N' hN').1 hP
  have hlN := (hX N' hN').1 hle
  obtain ⟨q', hq', hr, hL', hpre⟩ := reflect (N := N) ho ha hb hm hPN hlN (hsub hbN)
    (hT.model N hN).elem.1 hsub hL (hgb N' hN' (.inr hNN))
    (generics_mem hm hPN hlN ha (hX N' hN').2 (hT.coherent N' hN'))
    (fun e he ↦ ⟨(ZFSet.mem_sep.mp he).1, (ZFSet.mem_sep.mp he).2.1⟩)
    fun t p ht htb hp hpP hpa htp hn ↦ by
      obtain ⟨hs, hsr, hsq, -⟩ := splice_spec hb hL.1 htb ht
      have hsa : dom (splice t b q) ⊆ a := fun x hx ↦ by
        rcases mem_dom_splice.mp hx with h | h
        exacts [hbs (htb h), hL.2.1 h.1]
      have hm {K} (hK : K ∈ ZFSet.sep (fun K ↦ K = N ∨ N ∈ K) (T ∩ N')) :
          K ∈ T ∧ K ∈ N' ∧ (K = N ∨ N ∈ K) :=
        ⟨(ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hK).1).1,
          (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hK).1).2, (ZFSet.mem_sep.mp hK).2⟩
      have hNK {K} (hK : K ∈ ZFSet.sep (fun K ↦ K = N ∨ N ∈ K) (T ∩ N')) : N ⊆ K := by
        obtain ⟨h₁, -, rfl | h₂⟩ := hm hK
        exacts [fun _ h ↦ h, hT.subset hN h₁ h₂]
      obtain ⟨r, hr, hrb, hra, hrg⟩ := hih (fun K hK ↦ ⟨(hX K (hm hK).1).1, (hX K (hm hK).1).2,
        hNK hK hbN⟩) _ (fun K hK ↦ loc_extend hb hb (fun _ h ↦ h) hbs (hL.mono (hNK hK)) ht htb)
        hs hsa fun K hK ↦ by
          rw [hsr]
          exact (hgb K (hm hK).1 (hm hK).2.2).mono ht htb
      refine ⟨t, .refl ht.mem_left, htb, r, ZFSet.mem_sep.mpr ⟨hr.mem_left, hra, fun K hK ↦ ?_⟩,
        hr.trans (hn.1 _ hsq (by rw [hsr]; exact .refl ht.mem_left)), by
          rw [hrb, hsr]; exact .refl ht.mem_left⟩
      obtain ⟨hKT, hKN⟩ := ZFSet.mem_inter.mp hK
      rcases hT.total K hKT N hN with h | h | h
      · exact (hga K hKT h).mono (hr.trans hsq) hra
      · exact hrg K (ZFSet.mem_sep.mpr ⟨hK, .inl h⟩)
      · exact hrg K (ZFSet.mem_sep.mpr ⟨hK, .inr h⟩)
  refine ⟨q', hq', hr, hL', fun K hK hKN ↦ genAt_of_predense ha hL'.1 hL'.2.1 fun v hv ↦ ?_⟩
  obtain ⟨e, he, -, w, h₁, h₂⟩ := hpre v hv
  exact ⟨e, (ZFSet.mem_sep.mp he).2.2 K (ZFSet.mem_inter.mpr ⟨hK, hKN⟩), w, h₁, h₂⟩

/-- A state can be extended so as to meet a dense set of its submodel. -/
theorem exists_state_meets (ho : TopName S o) (hT : IsChain M.carrier θ T)
    (hX : ∀ N ∈ T, X ⊆ N ∧ a ∈ N) (hP : (full S).P ∈ X) (hle : (full S).le ∈ X)
    (ha : a ∈ insert κ κ) (h : State S T a q b N) (hw : w ∈ N) :
    ∃ q', (full S).Le q' q ∧ restrict q' b = restrict q b ∧ State S T a q' b N ∧
      Meets S a N w q' := by
  by_cases hD : (∀ x ∈ w, x ∈ (full S).P ∧ dom x ⊆ a) ∧
    ∀ x ∈ (full S).P, dom x ⊆ a → ∃ d ∈ w, ZFSet.pair d x ∈ (full S).le
  swap
  · exact ⟨q, .refl h.2.2.2.1.1, rfl, h, fun h₁ h₂ ↦ (hD ⟨h₁, h₂⟩).elim⟩
  obtain ⟨hN, hba, hbN, hL, hgb, hga⟩ := h
  have hb : b ∈ insert κ κ := ZFSet.mem_insert_of_mem _ (stage_subset S ha hba)
  have hbs : b ⊆ a := (csIter_isOrdinal S ha).isTransitive _ hba
  obtain ⟨q', hq', hr, hL', hpre⟩ := reflect (N := N) ho ha hb (hT.model N hN) ((hX N hN).1 hP)
    ((hX N hN).1 hle) hbN (hT.model N hN).elem.1 (fun _ h ↦ h) hL (hgb N hN (.inl rfl)) hw hD.1
    fun t p ht htb hp hpP hpa htp hn ↦ by
      obtain ⟨hs, hsr, hsp, -⟩ := splice_spec hb hpP htb htp
      obtain ⟨d, hd, hds⟩ := hD.2 _ hs fun x hx ↦ by
        rcases mem_dom_splice.mp hx with h | h
        exacts [hbs (htb h), hpa h.1]
      have hdt := restrict_le hb hds
      rw [hsr] at hdt
      exact ⟨_, hdt, dom_restrict_subset, d, hd, ForcingPoset.Le.trans hds hsp,
        .refl hdt.mem_left⟩
  refine ⟨q', hq', hr, ⟨hN, hba, hbN, hL', by rwa [hr], fun K hK hKN ↦
    (hga K hK hKN).mono hq' hL'.2.1⟩, fun _ _ v hv hva hvq ↦ ?_⟩
  rw [restrict_self (spec_of hL'.1).2.1 hL'.2.1] at hvq
  obtain ⟨e, he, heN, u, h₁, h₂⟩ := hpre v hvq
  exact ⟨e, he, heN, _, restrict_mem_P ha h₁.mem_left, dom_restrict_subset,
    restrict_le_of_dom ha h₁ hva, restrict_le_of_dom ha h₂ (hD.1 e he).2⟩

/-- **The limit step.** -/
theorem extends_limit (ho : TopName S o) (hP : (full S).P ∈ X) (hle : (full S).le ∈ X)
    (ha : a ∈ insert κ κ) (hlim : ∀ x ∈ a, insert x x ∈ a)
    (hih : ∀ b' ∈ a, ∀ b ∈ insert b' b', ∀ T, IsChain M.carrier θ T → Extends S X b' b T)
    (hba : b ∈ a) (hT : IsChain M.carrier θ T) : Extends S X a b T := by
  induction hρ : ZFSet.rank T using WellFoundedLT.induction generalizing b T with
  | ind ρ ihT =>
  subst hρ
  intro hX q hL hq hqa hg
  by_cases hne : ∃ N, N ∈ T
  swap
  · exact ⟨q, .refl hq, rfl, hqa, fun N hN ↦ (hne ⟨N, hN⟩).elim⟩
  obtain ⟨N₀, hN₀, hmin⟩ := hT.exists_least hne
  have hXa (N) (hN : N ∈ T) : X ⊆ N ∧ a ∈ N := ⟨(hX N hN).1, (hX N hN).2.1⟩
  have hao := csIter_isOrdinal S ha
  refine exists_fusion hT ha (fun q b N h w hw ↦ ?_) (N := N₀)
    ⟨hN₀, hba, (hX N₀ hN₀).2.2, hL N₀ hN₀, fun K hK _ ↦ hg K hK, fun K hK hKN ↦ ?_⟩
  swap
  · rcases hmin K hK with rfl | h
    exacts [(ZFSet.mem_irrefl _ hKN).elim, (ZFSet.mem_asymm h hKN).elim]
  -- the next model
  have ⟨K, hK, hwK, hwa⟩ : ∃ K ∈ T, (w ∈ K ∨ w = K) ∧ (w ∈ a → w ∈ K) := by
    by_cases hU : ∃ K ∈ T, w ∈ K
    · obtain ⟨K, hK, h⟩ := hU
      exact ⟨K, hK, .inl h, fun _ ↦ h⟩
    · rcases ZFSet.mem_union.mp hw with h | h
      · exact ⟨w, h, .inr rfl, fun hwa ↦ (ZFSet.mem_asymm hwa (hXa w h).2).elim⟩
      · obtain ⟨K, hK, h⟩ := ZFSet.mem_sUnion.mp h
        exact (hU ⟨K, hK, h⟩).elim
  have hN := h.1
  have ⟨N', hN', hNN', hKN'⟩ : ∃ N' ∈ T, (N' = N ∨ N ∈ N') ∧ (K = N' ∨ K ∈ N') := by
    rcases hT.total N hN K hK with h | h | h
    exacts [⟨K, hK, .inr h, .inl rfl⟩, ⟨K, hK, .inl h.symm, .inl rfl⟩, ⟨N, hN, .inl rfl, .inr h⟩]
  have hsub : N ⊆ N' := by
    rcases hNN' with rfl | h
    exacts [fun _ h ↦ h, hT.subset hN hN' h]
  have hKsub : K ⊆ N' := by
    rcases hKN' with rfl | h
    exacts [fun _ h ↦ h, hT.subset hK hN' h]
  have hb := h.2.1
  -- meeting the dense set
  have ⟨q₁, hq₁, hr₁, h₁, hme⟩ : ∃ q', (full S).Le q' q ∧ restrict q' b = restrict q b ∧
      State S T a q' b N ∧ (w ∈ N → Meets S a N w q') := by
    by_cases hwN : w ∈ N
    · obtain ⟨q', h₁, h₂, h₃, h₄⟩ := exists_state_meets ho hT hXa hP hle ha h hwN
      exact ⟨q', h₁, h₂, h₃, fun _ ↦ h₄⟩
    · exact ⟨q, .refl h.2.2.2.1.1, rfl, h, fun h ↦ (hwN h).elim⟩
  -- moving to the next model
  have ⟨q₂, hq₂, hr₂, hL₂, hg₂⟩ : ∃ q', (full S).Le q' q₁ ∧ restrict q' b = restrict q₁ b ∧
      Loc S a q' N' b ∧ ∀ K ∈ T, K ∈ N' → GenAt S a K q' := by
    rcases hNN' with rfl | hNN'
    · exact ⟨q₁, .refl h₁.2.2.2.1.1, rfl, h₁.2.2.2.1, h₁.2.2.2.2.2⟩
    refine exists_state_reflect ho hT hXa hP hle ha hN' hNN' ?_ h₁
    have hc : IsChain M.carrier θ (ZFSet.sep (fun K ↦ K = N ∨ N ∈ K) (T ∩ N')) :=
      (hT.below hN').above (ZFSet.mem_inter.mpr ⟨hN, hNN'⟩)
    refine ihT _ ?_ hb hc rfl
    refine lt_of_le_of_lt (ZFSet.rank_mono ?_) (ZFSet.rank_lt_of_mem hN')
    exact fun K hK ↦ (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hK).1).2
  -- moving to the next stage
  have hm' := hT.model N' hN'
  have ⟨b', hb', hbN', hbb, hwb⟩ : ∃ b' ∈ a, b' ∈ N' ∧ b ⊆ b' ∧ (w ∈ a → w ∈ b') := by
    by_cases hwa' : w ∈ a
    · by_cases hwb : w ∈ b
      · exact ⟨b, hb, hsub h.2.2.1, fun _ h ↦ h, fun _ ↦ hwb⟩
      · have hwN := hKsub (hwa hwa')
        exact ⟨insert w w, hlim w hwa', elemSubmodel_insert_mem hm'.mem hm'.regular hm'.omega
          hm'.elem.2.2 hwN hwN, fun x hx ↦ ZFSet.mem_insert_of_mem _ (ordinal_subset S
            (ZFSet.mem_insert_of_mem _ (stage_subset S ha hb)) (stage_subset S ha hwa') hwb hx),
          fun _ ↦ ZFSet.mem_insert _ _⟩
    · exact ⟨b, hb, hsub h.2.2.1, fun _ h ↦ h, fun h ↦ (hwa' h).elim⟩
  have hbI : b' ∈ insert κ κ := ZFSet.mem_insert_of_mem _ (stage_subset S ha hb')
  have hNK {K} (hK : K ∈ ZFSet.sep (fun K ↦ K = N' ∨ N' ∈ K) T) : K ∈ T ∧ N' ⊆ K := by
    obtain ⟨h₁, rfl | h₂⟩ := ZFSet.mem_sep.mp hK
    exacts [⟨h₁, fun _ h ↦ h⟩, ⟨h₁, hT.subset hN' h₁ h₂⟩]
  have hbbi : b ∈ insert b' b' := ZFSet.mem_insert_iff.mpr
    (((hao.mem hb).subset_iff_eq_or_mem (hao.mem hb')).mp hbb)
  obtain ⟨s, hs, hsb, hsd, hsg⟩ := hih b' hb' b hbbi _ (hT.above hN')
    (fun K hK ↦ ⟨(hX K (hNK hK).1).1, (hNK hK).2 hbN', (hNK hK).2 (hsub h.2.2.1)⟩)
    (restrict q₂ b') (fun K hK ↦ loc_restrict ho (hT.model K (hNK hK).1) hbI hbb
      ((hNK hK).2 hbN') (hL₂.mono (hNK hK).2)) (restrict_mem_P hbI hL₂.1) dom_restrict_subset
    fun K hK ↦ by
      rw [restrict_restrict_of_subset hbb, hr₂, hr₁]
      refine h.2.2.2.2.1 K (hNK hK).1 ?_
      rcases hNN' with rfl | hNN'
      · exact (ZFSet.mem_sep.mp hK).2
      · exact .inr ((hNK hK).2 hNN')
  have hbs' : b' ⊆ a := hao.isTransitive _ hb'
  obtain ⟨h₃, hr₃, hq₃, -⟩ := splice_spec hbI hL₂.1 hsd hs
  have hL₃ := loc_extend (ZFSet.mem_insert_of_mem _ (stage_subset S ha hb)) hbI hbb hbs' hL₂ hs hsd
  refine ⟨splice s b' q₂, b', N', ⟨hN', hb', hbN', hL₃, fun K hK hKN ↦ ?_, fun K hK hKN ↦
    (hg₂ K hK hKN).mono hq₃ hL₃.2.1⟩, hq₃.trans (hq₂.trans hq₁), ?_, hbb, hsub, hwb, fun _ ↦ ?_,
      fun hwN ↦ ?_⟩
  · rw [hr₃]
    exact hsg K (ZFSet.mem_sep.mpr ⟨hK, hKN⟩)
  · rw [← restrict_restrict_of_subset hbb, hr₃, hsb, restrict_restrict_of_subset hbb, hr₂, hr₁]
  · rcases hwK with h | rfl
    · exact .inl (hKsub h)
    · exact hKN'.symm
  · exact fun h₁ h₂ v hv hva hvq ↦ hme hwN h₁ h₂ v hv hva
      (ForcingPoset.Le.trans hvq (restrict_le ha (hq₃.trans hq₂)))

/-- **Extension of generic conditions.** The general case follows from single steps. -/
theorem extends_of_succ (ho : TopName S o) (hP : (full S).P ∈ X) (hle : (full S).le ∈ X)
    (hsucc : ∀ c ∈ κ, ∀ T, IsChain M.carrier θ T → Extends S X (insert c c) c T)
    (ha : a ∈ insert κ κ) (hb : b ∈ insert a a) (hT : IsChain M.carrier θ T) :
    Extends S X a b T := by
  induction hρ : ZFSet.rank a using WellFoundedLT.induction generalizing a b T with
  | ind ρ ih =>
  subst hρ
  have hao := csIter_isOrdinal S ha
  have haI {c} (hc : c ∈ a) : c ∈ insert κ κ := ZFSet.mem_insert_of_mem _ (stage_subset S ha hc)
  rcases ZFSet.mem_insert_iff.mp hb with rfl | hba
  · intro _ q _ hq hqa hg
    rw [restrict_self (spec_of hq).2.1 hqa] at hg
    exact ⟨q, .refl hq, rfl, hqa, hg⟩
  by_cases hlim : ∀ x ∈ a, insert x x ∈ a
  · exact extends_limit ho hP hle ha hlim (fun b' hb' b hb T hT ↦
      ih _ (ZFSet.rank_lt_of_mem hb') (haI hb') hb hT rfl) hba hT
  push Not at hlim
  obtain ⟨c, hc, hca⟩ := hlim
  have hco := hao.mem hc
  have hcs : a = insert c c := by
    refine ZFSet.ext fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
    · by_contra h
      have hxo := hao.mem hx
      have := (ZFSet.IsOrdinal.not_subset_iff_mem (ZFSet.isOrdinal_succ hco) hxo).not.mpr h
      rcases ((ZFSet.isOrdinal_succ hco).subset_iff_eq_or_mem hxo).mp (not_not.mp this) with h | h
      · exact hca (h ▸ hx)
      · exact hca (hao.isTransitive _ hx h)
    · rcases ZFSet.mem_insert_iff.mp hx with rfl | h
      exacts [hc, hao.isTransitive _ hc h]
  have hbc : b ∈ insert c c := hcs ▸ hba
  have hbcs : b ⊆ c := by
    rcases ZFSet.mem_insert_iff.mp hbc with rfl | h
    exacts [fun _ h ↦ h, hco.isTransitive _ h]
  have hcas : c ⊆ a := hao.isTransitive _ hc
  intro hX q hL hq hqa hg
  have hcN {N} (hN : N ∈ T) : c ∈ N := by
    have := (hT.model N hN).sUnion_mem (hX N hN).2.1
    convert this using 1
    ext x
    rw [hcs, ZFSet.mem_sUnion]
    refine ⟨fun h ↦ ⟨c, ZFSet.mem_insert _ _, h⟩, fun ⟨y, hy, h⟩ ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
    exacts [h, hco.isTransitive _ hy h]
  obtain ⟨s, hs, hsb, hsd, hsg⟩ := ih _ (ZFSet.rank_lt_of_mem hc) (haI hc) hbc hT rfl
    (fun N hN ↦ ⟨(hX N hN).1, hcN hN, (hX N hN).2.2⟩) (restrict q c)
    (fun N hN ↦ loc_restrict ho (hT.model N hN) (haI hc) hbcs (hcN hN) (hL N hN))
    (restrict_mem_P (haI hc) hq) dom_restrict_subset
    fun N hN ↦ by rw [restrict_restrict_of_subset hbcs]; exact hg N hN
  obtain ⟨hu, hur, huq, -⟩ := splice_spec (haI hc) hq hsd hs
  have hLu N (hN : N ∈ T) := loc_extend (haI hba) (haI hc) hbcs hcas (hL N hN) hs hsd
  have hsc := hsucc c (stage_subset S ha hc) T hT
  rw [← hcs] at hsc
  obtain ⟨r, hr, hrc, hra, hrg⟩ := hsc (fun N hN ↦ ⟨(hX N hN).1, (hX N hN).2.1, hcN hN⟩) _ hLu hu
    (fun x hx ↦ by
      rcases mem_dom_splice.mp hx with h | h
      exacts [hcas (hsd h), hqa h.1]) fun N hN ↦ by rw [hur]; exact hsg N hN
  refine ⟨r, hr.trans huq, ?_, hra, hrg⟩
  rw [← restrict_restrict_of_subset hbcs, hrc, hur, hsb, restrict_restrict_of_subset hbcs]

end TopologyByExample.Forcing.NoNewReals
