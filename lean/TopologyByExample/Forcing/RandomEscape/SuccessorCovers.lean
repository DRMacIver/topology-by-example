/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.Exhaust
public import TopologyByExample.Forcing.RandomEscape.Book
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Finite covers of a cylinder at a random stage

Let `U` be a relation between inputs, answers and conditions of the stage `β + 1` of the iteration
of random forcing, such that below each condition there is an answer to each input. For each input
and each cylinder, densely many conditions of the stage `β` force that three quarters of the
cylinder are covered by the last trees of finitely many conditions which give an answer below a
bound `K` (`exists_succCovers`).

In the extension by the stage `β`, the trees of the answering conditions are predense in random
forcing. So countably many of them cover the cylinder up to a null set.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel

/-- Every condition is compatible with an answer for each natural input. -/
@[expose] def Predense (M : Set ZFSet.{u}) [TransitiveModel M] (le α U : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega, ∀ p ∈ fsDomain M α,
    ∃ k ∈ ZFSet.omega, ∃ r ∈ fsDomain M α, ZFSet.pair (ZFSet.pair m k) r ∈ U ∧
      ∃ q ∈ fsDomain M α, ZFSet.pair q p ∈ le ∧ ZFSet.pair q r ∈ le

/-- The label `ξ` is the last coordinate of the condition `r` of the stage `β + 1`, or it is `∅` if
the condition has no last coordinate. -/
@[expose] def LastLabel (β r ξ : ZFSet.{u}) : Prop :=
  ZFSet.pair β ξ ∈ r ∨ (ξ = ∅ ∧ β ∉ dom r)

/-- The condition `w` of the stage `β` forces that the trees of finitely many labels cover three
quarters of the cylinder given by `s`. Each label is the last coordinate of a condition which gives
an answer below `K` to the input `m`, and whose restriction is above `w`. -/
@[expose] def SuccCovers (M : Set ZFSet.{u}) [TransitiveModel M]
    (le₂ e β U s m K w : ZFSet.{u}) : Prop :=
  ∃ F ∈ finSubsetsIn M U, ∃ S ∈ finSubsetsIn M (aleph1In M),
    (∀ ξ ∈ S, ∃ k ∈ K, ∃ r ∈ fsDomain M (insert β β),
      ZFSet.pair (ZFSet.pair m k) r ∈ F ∧ ZFSet.pair w (restrict r β) ∈ le₂ ∧ LastLabel β r ξ) ∧
    fsRndUnionCovers M β le₂ e w s S

/-- The covering relation is definable. -/
theorem definable_succCovers {M : Set ZFSet.{u}} [TransitiveModel M] {le₂ e β U s : ZFSet.{u}}
    (hle : le₂ ∈ M) (he : e ∈ M)
    (hef : ∀ α ∈ aleph2In M, apply e α ∈ funsIn M (aleph1In M) (fsRndTreeNames M α))
    (hβ : β ∈ aleph2In M) (hU : U ∈ M) (hs : s ∈ M) : Definable3 M (SuccCovers M le₂ e β U s) := by
  have hβM := trans aleph2In_mem hβ
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := fsDomain_mem (M := M) (insert_mem hβM hβM)
  have hFU := finSubsetsIn_mem hU
  have hF1 := finSubsetsIn_mem h1
  have hc : Definable2 M fun w S ↦ S ⊆ aleph1In M → fsRndUnionCovers M β le₂ e w s S :=
    ((((definablePred_fsRndUnionCovers hle he hef).reindex
      (fun | 0 => 0 | 1 => 2 | 2 => 1 | _ => 3)).spec hβM).spec hs).of_iff
        fun _ _ ↦ ⟨fun h ↦ h hβ, fun h _ ↦ h⟩
  have hd : Definable3 M fun m K w ↦ ∃ F ∈ finSubsetsIn M U, ∃ S ∈ finSubsetsIn M (aleph1In M),
      (∀ ξ ∈ S, ∃ k ∈ K, ∃ r ∈ fsDomain M (insert β β), ZFSet.pair (ZFSet.pair m k) r ∈ F ∧
        ZFSet.pair w (restrict r β) ∈ le₂ ∧ (ZFSet.pair β ξ ∈ r ∨ (ξ = ∅ ∧ β ∉ dom r))) ∧
      (S ⊆ aleph1In M → fsRndUnionCovers M β le₂ e w s S) := by zfdef [hc]
  refine hd.of_iff fun ρ _ ↦ exists_congr fun F ↦ and_congr_right fun _ ↦ exists_congr fun S ↦
    and_congr_right fun hS ↦ and_congr_right fun _ ↦ ?_
  exact ⟨fun h ↦ h ((mem_finSubsetsIn h1).mp hS).2.1, fun h _ ↦ h⟩

variable {M : CTM.{u}} (b : Book M) {β U : ZFSet.{u}}

/-- In the extension by the stage `β`, each tree has a subtree in the tree of the last label of an
answering condition whose restriction is in the filter. -/
private theorem exists_answer (hβ : β ∈ aleph2In M.carrier) (hU : U ∈ M.carrier)
    (hp : Predense M.carrier (fsIterLe M.carrier b.book (aleph2In M.carrier)) (insert β β) U)
    {K : Set ZFSet.{u}} (hK : IsGeneric (fsIterPoset M.carrier b.book b.book_mem b.func β
      (ZFSet.mem_insert_of_mem _ hβ)) K) {m ξ : ZFSet.{u}} (hm : m ∈ ZFSet.omega.{u})
    (hξ : ξ ∈ aleph1In M.carrier) :
    let g := genericSet (fsIterPoset M.carrier b.book b.book_mem b.func β
      (ZFSet.mem_insert_of_mem _ hβ)) K
    ∃ k ∈ ZFSet.omega.{u}, ∃ r ∈ fsDomain M.carrier (insert β β),
      ZFSet.pair (ZFSet.pair m k) r ∈ U ∧ restrict r β ∈ K ∧ ∃ η ∈ aleph1In M.carrier,
        LastLabel β r η ∧ ∃ ζ, fsRndEffTree (apply b.e β) g ζ ⊆ fsRndEffTree (apply b.e β) g ξ ∧
          fsRndEffTree (apply b.e β) g ζ ⊆ fsRndEffTree (apply b.e β) g η := by
  intro g
  have hβM := trans aleph2In_mem hβ
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hαM := trans aleph2In_mem (succ_mem_aleph2In hβ)
  have h2 : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  have hβ2 : Stage M β := ZFSet.mem_insert_of_mem _ hβ
  let P := fsIterPoset M.carrier b.book b.book_mem b.func β hβ2
  have hPM := P.P_mem
  have hP' := fsDomain_mem hαM
  have hl := fsIterLe_mem b.book_mem b.func h2
  have hmM : m ∈ M.carrier := trans omega_mem hm
  have hξM := trans aleph1In_mem hξ
  let D := ZFSet.sep (fun w ↦ ∃ q ∈ fsDomain M.carrier (insert β β), w = restrict q β ∧
    (∃ p ∈ fsDomain M.carrier (insert β β), ZFSet.pair β ξ ∈ p ∧
      ZFSet.pair q p ∈ fsIterLe M.carrier b.book (aleph2In M.carrier)) ∧
    ∃ k ∈ ZFSet.omega.{u}, ∃ r ∈ fsDomain M.carrier (insert β β),
      ZFSet.pair (ZFSet.pair m k) r ∈ U ∧
        ZFSet.pair q r ∈ fsIterLe M.carrier b.book (aleph2In M.carrier)) P.P
  have hsub := isOrdinal_aleph2In.isTransitive _ hβ
  obtain ⟨w, hwK, hw⟩ := hK.meets_dense D (sep_mem_of_definable (by zfdef) hPM) fun u hu ↦ by
    obtain ⟨hpP, hpr, -⟩ := fsIter_insert_spec (book := b.book) hβ hu hξ
    obtain ⟨k, hk, r, hr, hrU, q, hq, hqp, hqr⟩ := hp m hm _ hpP
    exact ⟨restrict q β, ZFSet.mem_sep.mpr ⟨restrict_mem_fsDomain hαM hβM hs hq, q, hq, rfl,
      ⟨_, hpP, ZFSet.mem_insert _ _, hqp⟩, k, hk, r, hr, hrU, hqr⟩,
        hpr ▸ fsIter_le_restrict h2 hβ2 hsub hqp⟩
  obtain ⟨-, q, hq, rfl, ⟨p, hpP, hξp, hqp⟩, k, hk, r, hr, hrU, hqr⟩ := ZFSet.mem_sep.mp hw
  have hf {x : ZFSet.{u}} (hx : x ∈ fsDomain M.carrier (insert β β)) :=
    ((mem_fsDomain hαM).mp hx).2.2.1
  have h1 {x : ZFSet.{u}} (hx : x ∈ fsDomain M.carrier (insert β β)) {η : ZFSet.{u}}
      (hη : ZFSet.pair β η ∈ x) : η ∈ aleph1In M.carrier :=
    (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hx).2.1 hη)).2
  have hle {x y : ZFSet.{u}} := mem_fsIterLe_iff (book := b.book) (p := x) (q := y)
    (fun _ h ↦ h) (aleph2In_mem (M := M.carrier))
  have hqd : β ∈ dom q := (hle.mp hqp).2.2.1 (mem_dom.mpr ⟨ξ, hξp⟩)
  have hqβ := pair_apply_mem (hf hq) hqd
  -- the last tree of `q` is a subtree of the last tree of each condition above `q`
  have hsubt {x η : ZFSet.{u}} (hx : x ∈ fsDomain M.carrier (insert β β))
      (hqx : ZFSet.pair q x ∈ fsIterLe M.carrier b.book (aleph2In M.carrier))
      (hη : ZFSet.pair β η ∈ x) : fsRndEffTree (apply b.e β) g (apply q β) ⊆
        fsRndEffTree (apply b.e β) g η := by
    have h := (hle.mp hqx).2.2.2 β (mem_dom.mpr ⟨η, hη⟩) (b.good β hβ)
    rw [apply_eq_of_mem (hf hx) hη] at h
    exact ((fsRandomStageWith_eval_spec M b.book_mem b.func hβ (apply_mem b.e_mem hβM)
      (b.stage β hβ) K hK).1 _ (h1 hq hqβ) _ (h1 hx hη)).mp
        ((fsNameMem_iff_forall_generic M b.book_mem b.func hβ2 (b.stage β hβ).2.1
          (hK.subset hwK) (h1 hq hqβ) (h1 hx hη)).mp h K hK hwK)
  refine ⟨k, hk, r, hr, hrU, hK.upward hwK (restrict_mem_fsDomain hαM hβM hs hr)
    (fsIter_le_restrict h2 hβ2 hsub hqr), ?_⟩
  by_cases hrd : β ∈ dom r
  · have h := pair_apply_mem (hf hr) hrd
    exact ⟨_, h1 hr h, .inl h, _, hsubt hpP hqp hξp, hsubt hr hqr h⟩
  · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, .inr ⟨rfl, hrd⟩, _, hsubt hpP hqp hξp,
      fsRndEffTree_empty _ _ ▸ (fsRndEffTree_isPrunedTree _ _ _).1.1⟩

/-- **Finite covers at a random stage.** Below each condition of the stage `β` there are a condition
`w` and a bound `K` such that `w` forces that finitely many answers below `K` cover three quarters
of a given cylinder. -/
theorem exists_succCovers (hβ : β ∈ aleph2In M.carrier) (hU : U ∈ M.carrier)
    (hUc : IsCountableIn M.carrier U)
    (hp : Predense M.carrier (fsIterLe M.carrier b.book (aleph2In M.carrier)) (insert β β) U)
    {s m v : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) (hm : m ∈ ZFSet.omega.{u})
    (hv : v ∈ fsDomain M.carrier β) :
    ∃ K ∈ ZFSet.omega.{u}, ∃ w ∈ fsDomain M.carrier β,
      ZFSet.pair w v ∈ fsIterLe M.carrier b.book (aleph2In M.carrier) ∧
        SuccCovers M.carrier (fsIterLe M.carrier b.book (aleph2In M.carrier)) b.e β U s m K w := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hβM := trans aleph2In_mem hβ
  have hs' : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hαM := trans aleph2In_mem (succ_mem_aleph2In hβ)
  have hsub := isOrdinal_aleph2In.isTransitive _ hβ
  have hβ2 : Stage M β := ZFSet.mem_insert_of_mem _ hβ
  let P := fsIterPoset M.carrier b.book b.book_mem b.func β hβ2
  have hef (i) (hi : i ∈ aleph2In M.carrier) : apply b.e i ∈
      funsIn M.carrier (aleph1In M.carrier) (fsRndTreeNames M.carrier i) :=
    (mem_funsIn h1M (fsRndTreeNames_mem (trans aleph2In_mem hi))).mpr
      ⟨apply_mem b.e_mem (trans aleph2In_mem hi), (b.stage i hi).2.2.1⟩
  obtain ⟨_, hn, hsn⟩ := mem_finSeqs.mp hs
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hsn := (mem_rndLevel hn).mpr hsn
  obtain ⟨_, _, _, _, hu₀, -⟩ := hp m hm ∅ (empty_mem_fsDomain hαM)
  obtain ⟨c, hc, hcf, hcs⟩ := hasSurjectionIn_of_hasInjectionIn hU hw hu₀ hUc
  have hcF := isFunction_of_isFunc hcf
  obtain ⟨K, hK, hvK⟩ := exists_generic M P hv
  let N := (M.extend P hK).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension P hK.one_mem
  let g := genericSet P K
  have hg : g ∈ N := genericSet_mem_genericExtension P hK.toIsFilter
  let t (ξ : ZFSet.{u}) := fsRndEffTree (apply b.e β) g ξ
  have h1N := hMN h1M
  obtain ⟨Λ, hΛ, hΛt⟩ := fsRndEffTree_map_mem_ext hMN hβM (apply_mem b.e_mem hβM)
    (b.stage β hβ).2.2.1 hg h1N fun _ h ↦ h
  have htB {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) : t ξ ∈ powersetIn N rndBinSeqs :=
    (mem_powersetIn rndBinSeqs_mem).mpr ⟨fsRndEffTree_mem_ext hMN hβM (b.stage β hβ).2.2.1 hξ hg,
      (fsRndEffTree_isPrunedTree _ _ _).1.1⟩
  -- the label of the entry with a given number
  let A (j ξ : ZFSet.{u}) : Prop := ∃ k ∈ ZFSet.omega.{u}, ∃ r ∈ fsDomain M.carrier (insert β β),
    ZFSet.pair j (ZFSet.pair (ZFSet.pair m k) r) ∈ c ∧ restrict r β ∈ g ∧
      (ZFSet.pair β ξ ∈ r ∨ (ξ = ∅ ∧ β ∉ dom r))
  have hAu {j ξ η : ZFSet.{u}} (h : A j ξ) (h' : A j η) : ξ = η := by
    obtain ⟨k, -, r, hr, hj, -, h⟩ := h
    obtain ⟨k', -, r', -, hj', -, h'⟩ := h'
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp (hcF.2 _ _ _ hj hj')
    rcases h with h | ⟨rfl, h⟩ <;> rcases h' with h' | ⟨rfl, h'⟩
    · exact ((mem_fsDomain hαM).mp hr).2.2.1.2 _ _ _ h h'
    · exact (h' (mem_dom.mpr ⟨_, h⟩)).elim
    · exact (h (mem_dom.mpr ⟨_, h'⟩)).elim
    · rfl
  have hBN : powersetIn N rndBinSeqs.{u} ∈ N := powersetIn_mem rndBinSeqs_mem
  obtain ⟨F, hF, hFf, hFs⟩ : ∃ F ∈ N, ZFSet.IsFunc ZFSet.omega (powersetIn N rndBinSeqs) F ∧
      ∀ j ∈ ZFSet.omega.{u}, (∃ ξ ∈ aleph1In M.carrier, A j ξ ∧ ZFSet.pair ξ (apply F j) ∈ Λ) ∨
        (apply F j = ∅ ∧ ∀ ξ ∈ aleph1In M.carrier, ¬ A j ξ) := by
    have hwN := hMN hw
    have hPN := hMN (fsDomain_mem hαM)
    have hcN := hMN hc
    have hβN := hMN hβM
    have hmN := hMN (trans hw hm)
    refine exists_selector_of_definable (M := N) (P := fun j T ↦ (∃ ξ ∈ aleph1In M.carrier, A j ξ ∧
      ZFSet.pair ξ T ∈ Λ) ∨ (T = ∅ ∧ ∀ ξ ∈ aleph1In M.carrier, ¬ A j ξ)) hwN hBN (by zfdef)
        fun j _ ↦ ?_
    by_cases h : ∃ ξ ∈ aleph1In M.carrier, A j ξ
    · obtain ⟨ξ, hξ, h⟩ := h
      exact ⟨t ξ, htB hξ, .inl ⟨ξ, hξ, h, (hΛt _ _).mpr ⟨hξ, rfl⟩⟩⟩
    · push Not at h
      exact ⟨∅, (mem_powersetIn rndBinSeqs_mem).mpr ⟨empty_mem N, ZFSet.empty_subset _⟩,
        .inr ⟨rfl, h⟩⟩
  have hFe {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) :
      (∃ ξ ∈ aleph1In M.carrier, A j ξ ∧ apply F j = t ξ) ∨
        (apply F j = ∅ ∧ ∀ ξ ∈ aleph1In M.carrier, ¬ A j ξ) := by
    rcases hFs j hj with ⟨ξ, hξ, h, h'⟩ | h
    · exact .inl ⟨ξ, hξ, h, ((hΛt _ _).mp h').2⟩
    · exact .inr h
  obtain ⟨J, hJ⟩ := rnd_predense_exhaust_cyl hsn hF hFf (fun j ↦ by
    rcases hFe (zfNat_mem_omega j) with ⟨ξ, -, -, h⟩ | ⟨h, -⟩
    · exact h ▸ (fsRndEffTree_isPrunedTree _ _ _).1
    · exact h ▸ ⟨ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩)
        fun Q hQ hQp hQm _ ↦ by
    obtain ⟨ξ, hξ, rfl⟩ := (fsRandomStageWith_eval_spec M b.book_mem b.func hβ
      (apply_mem b.e_mem hβM) (b.stage β hβ) K hK).2 Q hQ hQp hQm
    obtain ⟨k, hk, r, hr, hrU, hrK, η, hη, hrη, ζ, h1, h2⟩ := exists_answer b hβ hU hp hK hm hξ
    obtain ⟨_, hj, hjc⟩ := hcs _ hrU
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    have hA : A (zfNat j) η := ⟨k, hk, r, hr, hjc, (mem_genericSet hK.subset).mpr hrK, hrη⟩
    refine ⟨j, (fsRndEffTree_posMeas (apply b.e β) g ζ).trans_le (fsRndMeas_mono fun x hx ↦
      ZFSet.mem_inter.mpr ⟨h1 hx, ?_⟩)⟩
    rcases hFe hj with ⟨η', -, hA', h⟩ | ⟨-, h⟩
    · exact h ▸ hAu hA hA' ▸ h2 hx
    · exact (h η hη hA).elim
  -- finitely many entries
  obtain ⟨E, hE, S, hS, L, hL, w, hwK, hwE, hwS⟩ : ∃ E ∈ finSubsetsIn M.carrier U,
      ∃ S ∈ finSubsetsIn M.carrier (aleph1In M.carrier), ∃ L ∈ ZFSet.omega.{u}, ∃ w ∈ K,
        (∀ ξ ∈ S, ∃ k ∈ L, ∃ r ∈ fsDomain M.carrier (insert β β),
          ZFSet.pair (ZFSet.pair m k) r ∈ E ∧ P.Le w (restrict r β) ∧ LastLabel β r ξ) ∧
        ∀ i ∈ zfNat J, ∀ x ∈ apply F i, ∃ ξ ∈ S, x ∈ t ξ := by
    have h0 {X : ZFSet.{u}} (hX : X ∈ M.carrier) : ∅ ∈ finSubsetsIn M.carrier X :=
      (mem_finSubsetsIn hX).mpr ⟨empty_mem _, ZFSet.empty_subset _, isFiniteIn_empty⟩
    have hins {X a x : ZFSet.{u}} (hX : X ∈ M.carrier) (ha : a ∈ finSubsetsIn M.carrier X)
        (hx : x ∈ X) : insert x a ∈ finSubsetsIn M.carrier X := by
      obtain ⟨h1, h2, h3⟩ := (mem_finSubsetsIn hX).mp ha
      refine (mem_finSubsetsIn hX).mpr ⟨insert_mem (trans hX hx) h1, fun y hy ↦ ?_,
        isFiniteIn_insert (trans hX hx) h1 h3⟩
      rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
      exacts [hx, h2 hy]
    clear hJ
    induction J with
    | zero => exact ⟨∅, h0 hU, ∅, h0 h1M, ∅, ZFSet.omega_zero, v, hvK,
        fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    | succ J ih =>
      obtain ⟨E, hE, S, hS, L, hL, w, hwK, hwE, hwS⟩ := ih
      rcases hFe (zfNat_mem_omega J) with ⟨η, hη, ⟨k, hk, r, hr, hj, hrg, hrη⟩, h⟩ | ⟨h, -⟩
      · obtain ⟨w', hw'K, hw'w, hw'r⟩ := hK.directed hwK ((mem_genericSet hK.subset).mp hrg)
        obtain ⟨l, rfl⟩ := mem_omega_iff.mp hL
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        refine ⟨_, hins hU hE (ZFSet.pair_mem_prod.mp (hcf.1 hj)).2, _, hins h1M hS hη,
          zfNat (max l (k + 1)), zfNat_mem_omega _, w', hw'K, fun ξ hξ ↦ ?_, fun i hi x hx ↦ ?_⟩
        · rcases ZFSet.mem_insert_iff.mp hξ with rfl | hξ
          · exact ⟨_, zfNat_mem_iff.mpr (by omega), r, hr, ZFSet.mem_insert _ _, hw'r, hrη⟩
          · obtain ⟨k', hk', r', hr', h1, h2, h3⟩ := hwE ξ hξ
            exact ⟨k', zfNat_subset_iff.mpr (le_max_left _ _) hk', r', hr',
              ZFSet.mem_insert_of_mem _ h1, P.le_trans hw'w h2, h3⟩
        · rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
          · exact ⟨η, ZFSet.mem_insert _ _, h ▸ hx⟩
          · obtain ⟨ξ, hξ, hx⟩ := hwS i hi x hx
            exact ⟨ξ, ZFSet.mem_insert_of_mem _ hξ, hx⟩
      · refine ⟨E, hE, S, hS, L, hL, w, hwK, hwE, fun i hi x hx ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
        · exact (ZFSet.notMem_empty _ (h ▸ hx)).elim
        · exact hwS i hi x hx
  obtain ⟨hSM, hS1, -⟩ := (mem_finSubsetsIn h1M).mp hS
  obtain ⟨w₁, hw₁K, hw₁⟩ := exists_cond_fsRndUnionCovers M b.book_mem b.func b.e_mem hef hβ hsn hSM
    hS1 hK (hJ.le.trans (fsRndMeas_mono fun x hx ↦ by
      obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hx
      obtain ⟨h2, i, hi, hx⟩ := ZFSet.mem_sep.mp h2
      exact ZFSet.mem_inter.mpr ⟨h1, ZFSet.mem_sep.mpr ⟨h2, hwS i hi x hx⟩⟩))
  obtain ⟨w₂, hw₂K, hw₂w, hw₂w₁⟩ := hK.directed hwK hw₁K
  obtain ⟨w₃, hw₃K, hw₃w₂, hw₃v⟩ := hK.directed hw₂K hvK
  have hle {x y : ZFSet.{u}} (hx : x ∈ fsDomain M.carrier β) (hy : y ∈ fsDomain M.carrier β) :=
    mem_fsIterLe_iff_aleph2 (book := b.book) hsub hβM hx hy
  have h3 := hK.subset hw₃K
  refine ⟨L, hL, w₃, h3, (hle h3 hv).mp hw₃v, E, hE, S, hS, fun ξ hξ ↦ ?_,
    fun l hl hd q hq hqw ↦ ?_⟩
  · obtain ⟨k, hk, r, hr, h1, h2, h4⟩ := hwE ξ hξ
    exact ⟨k, hk, r, hr, h1, (hle h3 (restrict_mem_fsDomain hαM hβM hs' hr)).mp
      (P.le_trans hw₃w₂ (P.le_trans hw₂w h2)), h4⟩
  · exact hw₁ l hl hd q hq ((hle hq (hK.subset hw₁K)).mp (P.le_trans ((hle hq h3).mpr hqw)
      (P.le_trans hw₃w₂ hw₂w₁)))

end TopologyByExample.Forcing.RandomEscape
