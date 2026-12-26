/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuessing.Late
public import TopologyByExample.Forcing.FanGuessing.Internal
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.FanGuessing.CorrectGuess

/-!
# The fan guessing principle after an iteration

We consider an iteration of length `ω₂` over a model `M` of CH with the Laver property, such that
the functions of `M` meet countably many dense sets of the last model. Suppose that the filter at
each coordinate gives a function on the natural numbers, and that it can be moved such that a given
countable ordinal is read from this function. Then the fan guessing principle holds in the last
model. The guess at `δ` is a guess of `M`, and its index is read at a late coordinate.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Capturing

open TransitiveModel StageReflect ProperIteration DiamondModels
open PPointLimit Unpredictable Runs PartitionForcing

/-- An ordered pair does not belong to an ordinal. -/
theorem pair_notMem_ordinal {o x y : ZFSet.{u}} (ho : ZFSet.IsOrdinal o) : ZFSet.pair x y ∉ o := by
  intro h
  have hp := (ho.mem h).isTransitive
  have h1 : ({x} : ZFSet.{u}) ∈ ZFSet.pair x y := ZFSet.mem_pair.mpr (.inl rfl)
  have h2 : x ∈ ZFSet.pair x y := hp _ h1 (ZFSet.mem_singleton.mpr rfl)
  rcases ZFSet.mem_pair.mp h2 with h | h
  · exact ZFSet.mem_irrefl x (by
      have h' : x ∈ ({x} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
      rwa [← h] at h')
  · exact ZFSet.mem_irrefl x (by
      have h' : x ∈ ({x, y} : ZFSet.{u}) := ZFSet.mem_pair.mpr (.inl rfl)
      rwa [← h] at h')

/-- The set which contains the relevant part of each task. -/
private noncomputable def codeSet (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.prod ZFSet.omega (aleph1In V) ∪ ZFSet.prod ZFSet.omega
    (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) (ZFSet.prod ZFSet.omega (fins V)))

section Sets

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]

private theorem codeSet_mem : codeSet V ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  exact union_mem (prod_mem hw aleph1In_mem)
    (prod_mem hw (prod_mem (prod_mem hw hw) (prod_mem hw fins_mem)))

private theorem codeSet_small : HasInjectionIn V (codeSet V) (aleph1In V) := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hwo : ZFSet.omega.{u} ⊆ aleph1In V := omega_subset_aleph1In
  have hc : IsCardinalIn V (aleph1In V) := isCardinalIn_aleph1In
  have hwi := hasInjectionIn_of_subset hw hwo
  have hF := fins_mem (V := V)
  have hFi := hasInjectionIn_trans hF hw ho hasInjectionIn_fins hwi
  have key {a b : ZFSet.{u}} := hasInjectionIn_prod_of_bounds (A := a) (B := b) ho hc hwo
  exact hasInjectionIn_union_of_card ho hc hwo (prod_mem hw ho)
    (prod_mem hw (prod_mem (prod_mem hw hw) (prod_mem hw hF)))
    (key hw ho hwi (hasInjectionIn_refl ho))
    (key hw (prod_mem (prod_mem hw hw) (prod_mem hw hF)) hwi
      (key (prod_mem hw hw) (prod_mem hw hF) (key hw hw hwi hwi) (key hw hF hwi hFi)))

/-- The member `y` belongs to the answer which `Q` gives for the history `t`. -/
private def Answer (N : Set ZFSet.{u}) (o A B Q t y : ZFSet.{u}) : Prop :=
  ∃ s ∈ N, ∃ v ∈ N, ∃ e ∈ N, ∃ E ∈ N, s = comp A t ∧ v = comp B t ∧
    ZFSet.pair (dom t) (ZFSet.pair (ZFSet.pair s v) (ZFSet.pair e E)) ∈ Q ∧
      ((y ∈ ZFSet.prod ZFSet.omega o ∧ y ∈ e) ∨ (y ∉ ZFSet.prod ZFSet.omega o ∧ y ∈ E))

private theorem exists_answers {o A B Q Y : ZFSet.{u}} (ho : o ∈ N) (hA : A ∈ N) (hB : B ∈ N)
    (hQ : Q ∈ N) (hY : Y ∈ N) : ∃ F ∈ N, ∀ t ∈ N, t ⊆ ZFSet.prod o o → ∀ y,
      y ∈ section_ F Y t ↔ y ∈ Y ∧ Answer N o A B Q t y := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hwo := prod_mem hw ho
  have hoo := prod_mem ho ho
  have h1 : Definable2 N fun s t ↦ s = comp A t := definable_comp hA
  have h2 : Definable2 N fun s t ↦ s = comp B t := definable_comp hB
  have hd : Definable2 N (Answer N o A B Q) := by unfold Answer; zfdef [h1, h2]
  refine ⟨ZFSet.pairSep (Answer N o A B Q) (powersetIn N (ZFSet.prod o o)) Y,
    pairSep_mem hd (powersetIn_mem hoo) hY, fun t ht hts y ↦ ?_⟩
  rw [section_, ZFSet.mem_sep, ZFSet.mem_pairSep]
  refine and_congr_right fun hy ↦ ⟨?_, fun h ↦ ⟨t, (mem_powersetIn hoo).mpr ⟨ht, hts⟩, y, hy, rfl,
    h⟩⟩
  rintro ⟨t', -, y', -, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h

private theorem eq_comp_restrict {A T δ s : ZFSet.{u}} (hs : Restricts δ (comp A T) s) :
    s = comp A (restrict T δ) := by
  ext u
  constructor
  · intro hu
    obtain ⟨h, a, ha, -, -, q, -, rfl⟩ := hs.1 u hu
    obtain ⟨ζ, h1, h2⟩ := pair_mem_comp.mp h
    exact pair_mem_comp.mpr ⟨ζ, mem_restrict.mpr ⟨h1, a, ha, ζ, rfl⟩, h2⟩
  · intro hu
    obtain ⟨d, ζ, z, rfl, h1, h2⟩ := mem_comp.mp hu
    obtain ⟨h1, a, ha, ζ', he⟩ := mem_restrict.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hs.2 _ (pair_mem_comp.mpr ⟨ζ, h1, h2⟩) ⟨d, ha, {d, z}, ZFSet.mem_pair.mpr (.inr rfl), z,
      ZFSet.mem_pair.mpr (.inr rfl), rfl⟩

private theorem isGuess_comp {A B T : ZFSet.{u}} (hVN : V ⊆ N) (hT : IsGuessTable V A B)
    (hTf : ZFSet.IsFunc (aleph1In V) (aleph1In V) T) :
    IsGuess N ZFSet.omega (aleph1In V) (comp A T) (comp B T) := by
  have hwN : ZFSet.omega.{u} ∈ N := omega_mem
  refine ⟨fun a ha k hk ↦ ?_, fun u hu ↦ ?_, fun u hu ↦ ?_⟩
  · obtain ⟨ζ, hζ, hu⟩ := hTf.2 a ha
    obtain ⟨n, hn, r, hr, h1, h2⟩ := hT.value ζ (ZFSet.pair_mem_prod.mp (hTf.1 hζ)).2 k hk
    refine ⟨n, hn, r, hr, _, pair_mem (trans hwN hn) (trans hwN hr), rfl,
      pair_mem_comp.mpr ⟨ζ, hζ, h1⟩, fun p _ hp ↦ ?_⟩
    obtain ⟨ζ', h3, h4⟩ := pair_mem_comp.mp hp
    exact h2 p (hu ζ' h3 ▸ h4)
  · obtain ⟨d, ζ, z, rfl, h1, h2⟩ := mem_comp.mp hu
    obtain ⟨ζ', -, k, hk, n, hn, r, hr, he⟩ := hT.left _ h2
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
    have hp : ZFSet.pair n r ∈ N := pair_mem (trans hwN hn) (trans hwN hr)
    exact ⟨d, (ZFSet.pair_mem_prod.mp (hTf.1 h1)).1, k, hk, n, hn, r, hr, _, hp, _,
      pair_mem (trans hwN hk) hp, rfl, rfl, rfl⟩
  · obtain ⟨d, ζ, z, rfl, h1, h2⟩ := mem_comp.mp hu
    obtain ⟨ζ', -, n, hn, z', hz, he⟩ := hT.right _ h2
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
    have hz' : z' ∈ N := hVN (trans fins_mem (mem_fins (V := V) hn hz))
    exact ⟨d, (ZFSet.pair_mem_prod.mp (hTf.1 h1)).1, n, hn, z', hz', _,
      pair_mem (trans hwN hn) hz', hz, rfl, rfl⟩

/-- The correctness which is predicted gives the correctness of the final guesses. -/
private theorem isCorrect_of_guessRel {A B T Q q δ ζ f x e E : ZFSet.{u}} (hVN : V ⊆ N)
    (hT : IsGuessTable V A B) (hTN : T ∈ N) (hTf : ZFSet.IsFunc (aleph1In V) (aleph1In V) T)
    (hδ : δ ∈ aleph1In V) (hζ : ZFSet.pair δ ζ ∈ T) (he : e ∈ N) (hE : E ∈ N)
    (hQ : ∀ c ∈ N, ∀ c' ∈ N,
      Tr Q δ (ZFSet.pair (comp A (restrict T δ)) (comp B (restrict T δ))) c →
        Tr Q δ (ZFSet.pair (comp A (restrict T δ)) (comp B (restrict T δ))) c' → c = c')
    (hc : Tr Q δ (ZFSet.pair (comp A (restrict T δ)) (comp B (restrict T δ))) (ZFSet.pair e E))
    (hq : ∀ y, y ∈ q ↔ y ∈ codeSet V ∧ Answer N (aleph1In V) A B Q (restrict T δ) y)
    (h : GuessRel N δ (restrict T δ) q (f ∩ δ) (x ∩ δ) ζ
      (envOfList [ZFSet.omega, aleph1In V, A, B])) :
    IsCorrect N ZFSet.omega (aleph1In V) (comp A T) (comp B T) e E δ f x := by
  have hoo : ZFSet.IsOrdinal (aleph1In V) := isOrdinal_aleph1In
  have hδN := hVN (trans aleph1In_mem hδ)
  have hζN := hVN (trans aleph1In_mem (ZFSet.pair_mem_prod.mp (hTf.1 hζ)).2)
  have hAN := hVN hT.left_mem
  have hBN := hVN hT.right_mem
  have htN : restrict T δ ∈ N := restrict_mem hTN hδN
  have hδo : δ ⊆ aleph1In V := hoo.isTransitive _ hδ
  have hdom : dom (restrict T δ) = δ := by
    ext d
    rw [mem_dom]
    constructor
    · rintro ⟨v, hv⟩
      obtain ⟨-, a, ha, y, he⟩ := mem_restrict.mp hv
      exact (ZFSet.pair_inj.mp he).1 ▸ ha
    · intro hd
      obtain ⟨v, hv, -⟩ := hTf.2 d (hδo hd)
      exact ⟨v, mem_restrict.mpr ⟨hv, d, hd, v, rfl⟩⟩
  have hans (y : ZFSet.{u}) : Answer N (aleph1In V) A B Q (restrict T δ) y ↔
      ((y ∈ ZFSet.prod ZFSet.omega (aleph1In V) ∧ y ∈ e) ∨
        (y ∉ ZFSet.prod ZFSet.omega (aleph1In V) ∧ y ∈ E)) := by
    constructor
    · rintro ⟨_, -, _, -, e', he', E', hE', rfl, rfl, h1, h2⟩
      rw [hdom] at h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hQ _ (pair_mem he hE) _ (pair_mem he' hE') hc h1)
      exact h2
    · exact fun h ↦ ⟨_, comp_mem hAN htN, _, comp_mem hBN htN, e, he, E, hE, rfl, rfl,
        by rw [hdom]; exact hc, h⟩
  obtain ⟨s, hs, v, hv, h1, h2, h3⟩ := h
  obtain rfl := (isComp_iff hAN htN hδN hζN hs).mp h1
  obtain rfl := (isComp_iff hBN htN hδN hζN hv).mp h2
  -- Up to `δ` the extension of the history agrees with the function.
  have hext {d ξ : ZFSet.{u}} (hd : d ∈ δ ∨ d = δ) :
      ZFSet.pair d ξ ∈ insert (ZFSet.pair δ ζ) (restrict T δ) ↔ ZFSet.pair d ξ ∈ T := by
    rw [ZFSet.mem_insert_iff]
    constructor
    · rintro (h | h)
      · exact h ▸ hζ
      · exact (mem_restrict.mp h).1
    · intro h
      rcases hd with hd | rfl
      · exact .inr (mem_restrict.mpr ⟨h, d, hd, ξ, rfl⟩)
      · exact .inl (by rw [(hTf.2 d hδ).unique h hζ])
  have hread {g y : ZFSet.{u}} (h : Reads ZFSet.omega e δ g y) :
      Reads ZFSet.omega q δ (g ∩ δ) y := by
    refine ⟨h.1, fun i hi ↦ (h.2 i hi).trans (exists_congr fun ξ ↦ and_congr_right fun hξ ↦
      and_congr ?_ ⟨fun h ↦ ZFSet.mem_inter.mpr ⟨h, hξ⟩, fun h ↦ (ZFSet.mem_inter.mp h).1⟩)⟩
    have hp : ZFSet.pair i ξ ∈ ZFSet.prod ZFSet.omega (aleph1In V) :=
      ZFSet.pair_mem_prod.mpr ⟨hi, hδo hξ⟩
    have hp' : ZFSet.pair i ξ ∈ codeSet V := ZFSet.mem_union.mpr (.inl hp)
    rw [hq, hans, and_iff_right hp']
    exact ⟨fun h ↦ .inl ⟨hp, h⟩, fun h ↦ (h.resolve_right fun h ↦ h.1 hp).2⟩
  refine h3.congr (fun d hd k p ↦ ?_) (fun k p h ↦ ?_) (fun n z ↦ ?_) (fun y ↦ hread)
    (fun y ↦ hread) fun k hk n hn r hr i hi z hz ↦ ?_
  · rw [Tr, Tr, pair_mem_comp, pair_mem_comp]
    exact exists_congr fun ξ ↦ and_congr_left fun _ ↦ hext hd
  · obtain ⟨ξ, -, h⟩ := pair_mem_comp.mp h
    obtain ⟨_, _, k', _, n, hn, r, hr, hu⟩ := hT.left _ h
    exact ⟨n, hn, r, hr, (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hu).2).2⟩
  · rw [Tr, Tr, pair_mem_comp, pair_mem_comp]
    exact exists_congr fun ξ ↦ and_congr_left fun _ ↦ hext (.inr rfl)
  · have hno : ZFSet.pair k (ZFSet.pair (ZFSet.pair n r) (ZFSet.pair i z)) ∉
        ZFSet.prod ZFSet.omega (aleph1In V) := fun h ↦
      pair_notMem_ordinal hoo (ZFSet.pair_mem_prod.mp h).2
    have hyes : ZFSet.pair k (ZFSet.pair (ZFSet.pair n r) (ZFSet.pair i z)) ∈ codeSet V :=
      ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨hk, ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hr⟩, ZFSet.pair_mem_prod.mpr ⟨hi, mem_fins hi hz⟩⟩⟩))
    rw [Tr, hq, hans, and_iff_right hyes]
    exact ⟨fun h ↦ (h.resolve_left fun h ↦ hno h.1).2, fun h ↦ .inr ⟨hno, h⟩⟩

end Sets

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {B Sh : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- **The fan guessing principle after an iteration.** -/
theorem fanGuessingIn_iteration (hG : IsGeneric (full S) G) (hAll : AllPic S)
    (hCH : CHIn M.carrier) (hI : Invariant S ∅) (hS : SubsetsOf S B) (hB : B ∈ M.carrier)
    (hBc : IsCountableIn M.carrier B) (hSh : Sh ∈ M.carrier)
    (hread : ∀ A, IsGeneric (full S) A → ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega,
      ∃ l ∈ ZFSet.omega, DiamondModels.Reads Sh (coord A γ) n l ∧
        ∀ l' ∈ ZFSet.omega, DiamondModels.Reads Sh (coord A γ) n l' → l' = l)
    (hloc : ProperPreservation.Localizes M.carrier M.carrier (finalModel hG).carrier)
    (hground : ∀ D ∈ (finalModel hG).carrier, (∀ a ∈ ZFSet.omega, ∀ s ∈ finSeqs ZFSet.omega,
      ∃ t ∈ finSeqs ZFSet.omega, ZFSet.pair a t ∈ D ∧ s ⊆ t) →
        ∃ c ∈ M.carrier, ZFSet.IsFunc ZFSet.omega ZFSet.omega c ∧
          ∀ a ∈ ZFSet.omega, ∃ s ∈ finSeqs ZFSet.omega, ZFSet.pair a s ∈ D ∧ s ⊆ c)
    (hcan : ∀ Λ I, IsTable M.carrier Λ I → CanRead S B Sh Λ I G) :
    FanGuessingIn (finalModel hG).carrier := by
  let W := finalModel hG
  have hMW : M.carrier ⊆ W.carrier := ground_subset hG
  have h1 : aleph1In W.carrier = aleph1In M.carrier :=
    proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG
  have hoM : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨Λ, I, hT⟩ := exists_table hCH
  obtain ⟨A, C, hAC⟩ := exists_guessTable hCH
  have hAW := hMW hAC.left_mem
  have hCW := hMW hAC.right_mem
  intro Q hQ hQf
  rw [h1] at hQf ⊢
  obtain ⟨F, hF, hFi⟩ := exists_answers (hMW hoM) hAW hCW hQ (hMW (codeSet_mem (V := M.carrier)))
  obtain ⟨T, hTW, hTf, hpred⟩ := exists_predicting hG hAll hCH hI hS hB hBc hSh hread hT hloc
    (hcan Λ I hT) codeSet_mem codeSet_small hF guessRel_isFirstOrder
    (ps := [ZFSet.omega, aleph1In M.carrier, A, C]) (by
      intro p hp
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
      rcases hp with rfl | rfl | rfl | rfl
      exacts [hw, hoM, hAC.left_mem, hAC.right_mem])
    fun δ hδ _ t ht htf a ha _ b hb _ ↦ by
      have hq : section_ F (codeSet M.carrier) t ∈ W.carrier :=
        sep_mem_of_definable (by zfdef) (hMW codeSet_mem)
      exact exists_correct hMW h1 hloc hground hAC hδ ht htf hq ha hb
  refine ⟨comp A T, comp_mem hAW hTW, comp C T, comp_mem hCW hTW, isGuess_comp hMW hAC hTf,
    fun f hf hfs x hx hxs g hg hgf ↦ ?_⟩
  -- We take a member of a closed unbounded set of ordinals which are closed under `g`.
  obtain ⟨E, hE, hEc, hEg⟩ := IndependentSplitting.exists_club_closed (M := W.carrier)
    (R := fun ξ η ↦ ZFSet.pair ξ η ∈ g) (by zfdef) fun ξ hξ ↦ by
      rw [h1] at hξ ⊢
      obtain ⟨η, hη, -⟩ := hgf.2 ξ hξ
      exact ⟨η, (ZFSet.pair_mem_prod.mp (hgf.1 hη)).2, hη⟩
  unfold IsClubIn at hEc
  rw [h1] at hEc
  obtain ⟨δ, hδE, -, ζ, hζ, hK⟩ := hpred f hf x hx E hE hEc
  have hδ := hEc.1 hδE
  have hδT := (isOrdinal_aleph1In.mem hδ).isTransitive
  obtain ⟨h0, hcl⟩ := hEg δ hδE
  refine ⟨δ, hδ, ⟨∅, h0, rfl⟩, fun ξ hξ η _ hη ↦ ?_,
    fun s hs v hv e he B' hB' h hh c hc hrs hrv hhe hce hTr ↦ ?_⟩
  · obtain ⟨β, hβ, -, η', hη', h⟩ := hcl ξ hξ
    have hξo := isOrdinal_aleph1In.isTransitive _ hδ hξ
    rw [(hgf.2 ξ hξo).unique hη h]
    exact hδT _ hβ hη'
  · subst hhe hce
    obtain rfl := eq_comp_restrict hrs
    obtain rfl := eq_comp_restrict hrv
    have hδW := hMW (trans hoM hδ)
    have htW : restrict T δ ∈ W.carrier := restrict_mem hTW hδW
    exact isCorrect_of_guessRel hMW hAC hTW hTf hδ hζ he hB'
      (fun c hc c' hc' ↦ hQf δ hδ _ hh c hc c' hc') hTr
      (hFi _ htW fun u hu ↦ hTf.1 (mem_restrict.mp hu).1) hK

end TopologyByExample.Forcing.Capturing
