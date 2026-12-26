/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.Over
public import TopologyByExample.Forcing.SouslinExtension.Basic
import all TopologyByExample.Forcing.SplittingCompacta.Extension
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.SouslinExtension.Sequences
import TopologyByExample.Forcing.RandomSouslin.Tree
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector

/-!
# Splitting reals with supports after forcing with a Souslin tree

Let `V` split with supports over `M`, and let `S` be a Souslin tree of `V` which belongs to `M`.
Forcing with `S` adds no countable sequences, so only the supports of the new binary relations `Z`
on `ω₁` have to be found. Code by a relation `Z'` of `V` which nodes force which pairs into `Z`. For
many `δ` the restriction of `Z` to `δ` can be computed from the restriction of `Z'` to `δ` and
the set `B` of the nodes in the generic branch with codes less than `δ`. The set `B` consists of
predecessors of one node, so it belongs to `M`. Hence the computation does not change the support.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel

private theorem mem_or_eq_max {o x y : ZFSet.{u}} (ho : o.IsOrdinal) (hx : x ∈ o) (hy : y ∈ o) :
    ∃ z, (z = x ∨ z = y) ∧ x ∈ insert z z ∧ y ∈ insert z z := by
  rcases (ho.mem hx).mem_trichotomous (ho.mem hy) with h | rfl | h
  · exact ⟨y, .inr rfl, ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert _ _⟩
  · exact ⟨x, .inl rfl, ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
  · exact ⟨x, .inl rfl, ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ h⟩

private theorem mem_of_pair {V : Set ZFSet.{u}} [TransitiveModel V] {a b : ZFSet.{u}}
    (h : ZFSet.pair a b ∈ V) : a ∈ V ∧ b ∈ V := by
  have h₂ : ({a, b} : ZFSet.{u}) ∈ V := trans h (by unfold ZFSet.pair; simp)
  exact ⟨trans h₂ (by simp), trans h₂ (by simp)⟩

section Tree

variable {M : Set ZFSet.{u}} [TransitiveModel M] (V : CTM.{u}) {S : ZFSet.{u}}

/-- The nodes in a generic branch with codes in a countable set form a set of the ground model. -/
private theorem branch_mem (hSM : S ∈ M) (hMV : M ⊆ V.carrier) (hS : S ∈ V.carrier)
    (hT : IsBinarySouslinTreeIn V.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (b3SouslinTreePoset S hS hT) G) {c o δ : ZFSet.{u}} (hc : c ∈ M)
    (hci : IsInjection S o c) (hδ : δ ∈ M) (hδc : IsCountableIn V.carrier δ) :
    ∃ B ∈ M, ∀ p, p ∈ B ↔ p ∈ G ∧ ∃ x ∈ δ, ZFSet.pair p x ∈ c := by
  have hSV := hS
  have hcV := hMV hc
  have h1 : aleph1In V.carrier ∈ V.carrier := aleph1In_mem
  have ho := isOrdinal_aleph1In (M := V.carrier)
  have hle := @souslinTreePoset_le_iff V S hS hT
  have hdom : Definable2 V.carrier (fun p η : ZFSet.{u} ↦ dom p = η) :=
    (pureDelta0_dom_eq 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨β, hβ, hb⟩ := exists_bound (V := V.carrier)
    (R := fun x η ↦ ∀ p ∈ S, ZFSet.pair p x ∈ c → dom p = η) (by zfdef [hdom]) (hMV hδ) hδc (by
      intro x _
      by_cases hx : ∃ p ∈ S, ZFSet.pair p x ∈ c
      · obtain ⟨p, hp, hpx⟩ := hx
        refine ⟨dom p, hT.isOrdinal_dom hp, fun q hq hqx ↦ ?_⟩
        rw [hci.2 q hq p hp x (ZFSet.pair_mem_prod.mp (hci.1.1 hpx)).2 hqx hpx]
      · exact ⟨_, omega_subset_aleph1In (zfNat_mem_omega 0),
          fun p hp hpx ↦ (hx ⟨p, hp, hpx⟩).elim⟩)
  have hβV := trans h1 hβ
  obtain ⟨q, hq, ⟨η, hη, hβη, hqη⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ ∃ η ∈ aleph1In V.carrier, β ⊆ η ∧ dom q = η) (by zfdef [hdom]) (by
      intro p hp _
      obtain ⟨z, hz, h₁, h₂⟩ := mem_or_eq_max ho hβ (hT.isOrdinal_dom hp)
      have hzo : z ∈ aleph1In V.carrier := by
        rcases hz with rfl | rfl
        exacts [hβ, hT.isOrdinal_dom hp]
      have hsub {x : ZFSet.{u}} (hx : x ∈ insert z z) : x ⊆ z := by
        rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
        exacts [fun _ h ↦ h, (ho.mem hzo).isTransitive _ hx]
      obtain ⟨t, ht, htz, hpt⟩ := hT.2.2.2.2.1 p hp z hzo (hsub h₂)
      exact ⟨t, ht, hle.mpr ⟨ht, hp, hpt⟩, z, hzo, hsub h₁, htz⟩)
  have hqS : q ∈ S := hG.subset hq
  have hqM := trans hSM hqS
  refine ⟨ZFSet.sep (fun p ↦ p ⊆ q ∧ ∃ x ∈ δ, ZFSet.pair p x ∈ c) S,
    sep_mem_of_definable (by zfdef) hSM, fun p ↦ ?_⟩
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨hp, hpq, h⟩
    exact ⟨hG.upward hq hp (hle.mpr ⟨hqS, hp, hpq⟩), h⟩
  · rintro ⟨hp, x, hx, hpx⟩
    have hpS : p ∈ S := hG.subset hp
    refine ⟨hpS, ?_, x, hx, hpx⟩
    obtain ⟨t, ht, htp, htq⟩ := hG.directed hp hq
    obtain ⟨-, -, htp⟩ := hle.mp htp
    obtain ⟨htS, -, htq⟩ := hle.mp htq
    refine hT.subset_of_subset hpS htS htp htq ?_
    obtain ⟨γ, hγ, h⟩ := hb x hx
    rw [h p hpS hpx, hqη]
    exact (ho.mem hη).isTransitive _ (hβη hγ)

/-- **Souslin trees of the ground model.** If `V` splits with supports over `M`, then so does the
extension of `V` by a Souslin tree which belongs to `M`. -/
theorem SplittingOver.souslinTree (h : SplittingOver M V.carrier) (hMV : M ⊆ V.carrier)
    (haleph : aleph1In V.carrier = aleph1In M) (hSM : S ∈ M)
    (hSc : HasInjectionIn M S (aleph1In M)) (hS : S ∈ V.carrier)
    (hT : IsBinarySouslinTreeIn V.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (b3SouslinTreePoset S hS hT) G) :
    SupportedSplittingIn (V.extend _ hG).carrier := by
  let P := b3SouslinTreePoset S hS hT
  let K := (V.extend P hG).carrier
  have hVK : V.carrier ⊆ K := subset_genericExtension P hG.one_mem
  have hK1 : aleph1In K = aleph1In V.carrier := souslinTree_aleph1In_eq V hS hT hG
  have ho : aleph1In M ∈ M := aleph1In_mem
  have hord := isOrdinal_aleph1In (M := M)
  have hO := prod_mem ho ho
  have hOO := prod_mem hO hO
  have hoV := hMV ho
  have hOV := hMV hO
  have hoK := hVK hoV
  have hOK := hVK hOV
  obtain ⟨κ, hκ, r, hr, N, hN, hinj, hcount, hsplit, hseq, hpull⟩ := h
  rw [haleph] at hcount hsplit hseq
  refine ⟨κ, hVK hκ, r, hVK hr, N, hVK hN, ?_, ?_, ?_, ?_⟩
  · rw [souslinTree_powersetIn_omega_eq V hS hT hG]
    obtain ⟨f, hf, hfi⟩ := hinj
    exact ⟨f, hVK hf, hfi⟩
  · intro E hE hEr hEc
    rw [hK1, haleph] at hEr
    obtain ⟨hE', hEc'⟩ := souslinTree_countable_mem V hS hT hG hOV hE hEc
      (isRel_iff_subset.mp hEr)
    obtain ⟨A, hA, hAκ, ⟨f, hf, hfi⟩, hAE⟩ := hcount E hE' hEr hEc'
    exact ⟨A, hVK hA, hAκ, ⟨f, hVK hf, hfi⟩, hAE⟩
  · rw [hK1, haleph]
    intro A _ B _ C _ X _ L _ Y _ hAX hBL hCY
    have hm {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ N) : x ∈ V.carrier ∧ y ∈ V.carrier :=
      mem_of_pair (trans hN h)
    exact hsplit A (hm hAX).1 B (hm hBL).1 C (hm hCY).1 X (hm hAX).2 L (hm hBL).2 Y (hm hCY).2
      hAX hBL hCY
  rw [hK1, haleph]
  intro Z hZ hZr
  have hZo := isRel_iff_subset.mp hZr
  obtain ⟨E, hE, -, hZE⟩ := exists_decisions V P hG hZ hOV
  obtain ⟨c, hc, hci⟩ := hSc
  obtain ⟨π, hπ, hπi⟩ := hasInjectionIn_card_prod_self ho isCardinalIn_aleph1In
    (omega_subset_aleph1In (M := M))
  have hcV := hMV hc
  have hπV := hMV hπ
  have hcK := hVK hcV
  have hπK := hVK hπV
  have hEK := hVK hE
  have hSK := hVK hS
  -- The relation coding the decisions.
  let Z' := ZFSet.sep (fun z ↦ ∃ x ∈ aleph1In M, ∃ y ∈ aleph1In M, z = ZFSet.pair x y ∧
    ∃ p ∈ S, ZFSet.pair p x ∈ c ∧ ∃ e ∈ ZFSet.prod (aleph1In M) (aleph1In M),
      ZFSet.pair e y ∈ π ∧ ZFSet.pair p e ∈ E) (ZFSet.prod (aleph1In M) (aleph1In M))
  have hZ'V : Z' ∈ V.carrier := sep_mem_of_definable (by zfdef) hOV
  have hZ' {x y p e : ZFSet.{u}} (hp : p ∈ S) (he : e ∈ ZFSet.prod (aleph1In M) (aleph1In M))
      (hx : ZFSet.pair p x ∈ c) (hy : ZFSet.pair e y ∈ π) :
      ZFSet.pair x y ∈ Z' ↔ ZFSet.pair p e ∈ E := by
    have hxo := (ZFSet.pair_mem_prod.mp (hci.1.1 hx)).2
    have hyo := (ZFSet.pair_mem_prod.mp (hπi.1.1 hy)).2
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, x', -, y', -, hxy, p', hp', hx', e', he', hy', h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxy
      rwa [hci.2 p hp p' hp' x hxo hx hx', hπi.2 e he e' he' y hyo hy hy']
    · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hxo, hyo⟩, x, hxo, y, hyo, rfl, p, hp, hx, e, he, hy,
        h⟩
  obtain ⟨a, ha, haf, hstage⟩ := hseq Z' hZ'V (isRel_iff_subset.mpr ZFSet.sep_subset)
  refine ⟨a, hVK ha, haf, fun f hf hff ↦ ?_⟩
  have hΓ : genericSet P G ∈ K := genericSet_mem_genericExtension P hG.toIsFilter
  have hΓm {p : ZFSet.{u}} : p ∈ genericSet P G ↔ p ∈ G := mem_genericSet hG.subset
  have hπf {e : ZFSet.{u}} (he : e ∈ ZFSet.prod (aleph1In M) (aleph1In M)) := pair_apply hπi.1 he
  have hcf {p : ZFSet.{u}} (hp : p ∈ S) := pair_apply hci.1 hp
  -- A function bounding the values of `f` and the codes used below each ordinal.
  let R (ξ η : ZFSet.{u}) : Prop := (∀ ζ ∈ aleph1In M, ZFSet.pair ξ ζ ∈ f → ζ ∈ η) ∧
    ∀ u ∈ aleph1In M, ∀ v ∈ aleph1In M, (u ∈ ξ ∨ u = ξ) → (v ∈ ξ ∨ v = ξ) →
      (∃ y ∈ η, ZFSet.pair (ZFSet.pair u v) y ∈ π) ∧
      (ZFSet.pair u v ∈ Z → ∃ y ∈ η, ∃ p ∈ genericSet P G, ZFSet.pair p y ∈ c ∧
        ZFSet.pair p (ZFSet.pair u v) ∈ E)
  have hR : Definable2 K R := by
    unfold R
    zfdef
  have hoe : aleph1In K = aleph1In M := hK1.trans haleph
  have hRe (ξ) (hξ : ξ ∈ aleph1In M) : ∃ η ∈ aleph1In M, R ξ η := by
    have hξK := trans hoK hξ
    have hiK : insert ξ ξ ∈ K := insert_mem hξK hξK
    have hic : IsCountableIn K (insert ξ ξ) :=
      isCountableIn_of_mem_aleph1In (hoe.symm ▸ isLimitOrdinal_aleph1In.2.2 ξ hξ)
    have hD := prod_mem hiK hiK
    have hDc := isCountableIn_prod hiK hiK hic hic
    have hDo {e : ZFSet.{u}} (he : e ∈ ZFSet.prod (insert ξ ξ) (insert ξ ξ)) :
        e ∈ ZFSet.prod (aleph1In M) (aleph1In M) := by
      obtain ⟨u, hu, v, hv, rfl⟩ := ZFSet.mem_prod.mp he
      have hs := hord.isTransitive _ (isLimitOrdinal_aleph1In.2.2 ξ hξ)
      exact ZFSet.pair_mem_prod.mpr ⟨hs hu, hs hv⟩
    obtain ⟨γ₁, hγ₁, h₁⟩ := exists_bound (V := K) (R := fun e y ↦ ZFSet.pair e y ∈ π)
      (by zfdef) hD hDc fun e he ↦ ⟨_, hoe ▸ apply_mem_codomain hπi.1 (hDo he), hπf (hDo he)⟩
    obtain ⟨γ₂, hγ₂, h₂⟩ := exists_bound (V := K) (R := fun e y ↦ e ∈ Z →
      ∃ p ∈ genericSet P G, ZFSet.pair p y ∈ c ∧ ZFSet.pair p e ∈ E) (by zfdef) hD hDc
      fun e he ↦ by
        by_cases heZ : e ∈ Z
        · obtain ⟨p, hp, hpe⟩ := (hZE e (hDo he)).mp heZ
          have hpS : p ∈ S := hG.subset hp
          exact ⟨_, hoe ▸ apply_mem_codomain hci.1 hpS,
            fun _ ↦ ⟨p, hΓm.mpr hp, hcf hpS, hpe⟩⟩
        · exact ⟨_, omega_subset_aleph1In (zfNat_mem_omega 0), fun h ↦ (heZ h).elim⟩
    rw [hoe] at hγ₁ hγ₂
    obtain ⟨γ₃, hγ₃, h₃, h₄⟩ := exists_upper hγ₁ hγ₂
    obtain ⟨η, hη, h₅, h₆⟩ := exists_upper hγ₃ (apply_mem_codomain hff hξ)
    have hηt := (hord.mem hη).isTransitive
    refine ⟨η, hη, fun ζ _ hζ ↦ (pair_iff hff hξ).mp hζ ▸ h₆, fun u _ v _ hu hv ↦ ?_⟩
    have he : ZFSet.pair u v ∈ ZFSet.prod (insert ξ ξ) (insert ξ ξ) :=
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_iff.mpr hu.symm, ZFSet.mem_insert_iff.mpr hv.symm⟩
    obtain ⟨y, hy, hyπ⟩ := h₁ _ he
    obtain ⟨y', hy', h'⟩ := h₂ _ he
    exact ⟨⟨y, hηt _ (hηt _ h₅ h₃) hy, hyπ⟩, fun hZ ↦ ⟨y', hηt _ (hηt _ h₅ h₄) hy', h' hZ⟩⟩
  obtain ⟨φ, hφ, hφf, hφR⟩ := exists_selector_of_definable hoK hoK hR hRe
  -- The function is bounded by one of the model before the last step.
  obtain ⟨F, hF, hFf, hFd, hFc, hFφ⟩ := ccc_countable_approx V P
    (b3SouslinTreePoset_hasCCC S hS hT) hG hoV hoV hφ hφf
  obtain ⟨g, hg, hgf, hgF⟩ := exists_selector_of_definable
    (P := fun ξ η ↦ ∀ B ∈ ran F, ZFSet.pair ξ B ∈ F → ∀ x ∈ B, x ∈ η) hoV hoV (by
      have := ran_mem hF
      zfdef) (by
      intro ξ hξ
      obtain ⟨hs, hc⟩ := hFc ξ hξ
      have hm : apply F ξ ∈ V.carrier := by
        have := pair_apply_mem hFf (hFd.symm ▸ hξ)
        exact (mem_of_pair (trans hF this)).2
      obtain ⟨η, hη, h⟩ := exists_bound_of_isCountableIn_aleph1 hm (haleph.symm ▸ hs) hc
      exact ⟨η, haleph ▸ hη, fun B _ hB x hx ↦ h x (apply_eq_of_mem hFf hB ▸ hx)⟩)
  have hφg {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) : apply φ ξ ∈ apply g ξ :=
    hgF ξ hξ _ (mem_ran.mpr ⟨ξ, pair_apply_mem hFf (hFd.symm ▸ hξ)⟩)
      (pair_apply_mem hFf (hFd.symm ▸ hξ)) _ (hFφ ξ hξ)
  obtain ⟨δ, hδ, h0, hcl, A, hA, E₀, hE₀, hAE, hE₀r, hAa, hE₀Z⟩ := hstage g hg hgf
  have hδM := trans ho hδ
  have hδt := (hord.mem hδ).isTransitive
  have hδo := hord.isTransitive _ hδ
  have hφδ {ξ : ZFSet.{u}} (hξ : ξ ∈ δ) : apply φ ξ ⊆ δ := by
    have hgδ := hcl ξ hξ _ (apply_mem_codomain hgf (hδo hξ)) (pair_apply hgf (hδo hξ))
    exact hδt _ (hδt _ hgδ (hφg (hδo hξ)))
  obtain ⟨B, hB, hBm⟩ := branch_mem V hSM hMV hS hT hG hc hci hδM
    (isCountableIn_of_mem_aleph1In (haleph.symm ▸ hδ))
  let d := ZFSet.sep (fun z ↦ ∃ u ∈ δ, ∃ v ∈ δ, ∃ x ∈ aleph1In M, ∃ y ∈ aleph1In M,
    z = ZFSet.pair (ZFSet.pair u v) (ZFSet.pair x y) ∧ (∃ p ∈ B, ZFSet.pair p x ∈ c) ∧
      ZFSet.pair (ZFSet.pair u v) y ∈ π)
    (ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) (ZFSet.prod (aleph1In M) (aleph1In M)))
  have hd : d ∈ M := sep_mem_of_definable (by zfdef) hOO
  have hAE' := hpull A E₀ hAE d hd ZFSet.sep_subset
  have hE₁ := (mem_of_pair (trans hN hAE')).2
  refine ⟨δ, hδ, h0, fun ξ hξ η hη h ↦ hφδ hξ ((hφR ξ (hδo hξ)).1 η hη h), A, hVK hA, _, hVK hE₁,
    hAE', isRel_iff_subset.mpr ZFSet.sep_subset, hAa, fun u hu v hv ↦ ?_⟩
  have huv : ZFSet.pair u v ∈ ZFSet.prod (aleph1In M) (aleph1In M) :=
    ZFSet.pair_mem_prod.mpr ⟨hδo hu, hδo hv⟩
  rw [pullback, ZFSet.mem_sep, and_iff_right huv]
  constructor
  · rintro ⟨e, he, hed⟩
    obtain ⟨-, u', -, v', -, x, -, y, -, hz, ⟨p, hp, hpx⟩, hy⟩ := ZFSet.mem_sep.mp hed
    obtain ⟨huv', rfl⟩ := ZFSet.pair_inj.mp hz
    rw [← huv'] at hy
    obtain ⟨hpG, x', hx', hpx'⟩ := (hBm p).mp hp
    have hpS : p ∈ S := hG.subset hpG
    obtain rfl : x' = x := ((pair_iff hci.1 hpS).mp hpx').symm.trans ((pair_iff hci.1 hpS).mp hpx)
    have hyδ : y ∈ δ := by
      obtain ⟨z, hz, h₁, h₂⟩ := mem_or_eq_max (hord.mem hδ) hu hv
      have hzδ : z ∈ δ := by rcases hz with rfl | rfl <;> assumption
      obtain ⟨⟨y', hy', hyπ⟩, -⟩ := (hφR z (hδo hzδ)).2 u (hδo hu) v (hδo hv)
        (ZFSet.mem_insert_iff.mp h₁).symm (ZFSet.mem_insert_iff.mp h₂).symm
      obtain rfl := ((pair_iff hπi.1 huv).mp hyπ).symm.trans ((pair_iff hπi.1 huv).mp hy)
      exact hφδ hzδ hy'
    exact (hZE _ huv).mpr ⟨p, hpG, (hZ' hpS huv hpx hy).mp ((hE₀Z _ hx' _ hyδ).mp he)⟩
  · intro huvZ
    obtain ⟨z, hz, h₁, h₂⟩ := mem_or_eq_max (hord.mem hδ) hu hv
    have hzδ : z ∈ δ := by rcases hz with rfl | rfl <;> assumption
    obtain ⟨⟨y, hy, hyπ⟩, h⟩ := (hφR z (hδo hzδ)).2 u (hδo hu) v (hδo hv)
      (ZFSet.mem_insert_iff.mp h₁).symm (ZFSet.mem_insert_iff.mp h₂).symm
    obtain ⟨x, hx, p, hp, hpx, hpE⟩ := h huvZ
    have hxδ := hφδ hzδ hx
    have hyδ := hφδ hzδ hy
    have hpG := hΓm.mp hp
    refine ⟨ZFSet.pair x y, (hE₀Z x hxδ y hyδ).mpr ((hZ' (hG.subset hpG) huv hpx hyπ).mpr hpE), ?_⟩
    have hxy := ZFSet.pair_mem_prod.mpr ⟨hδo hxδ, hδo hyδ⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huv, hxy⟩, u, hu, v, hv, x, hδo hxδ, y,
      hδo hyδ, rfl, ⟨p, (hBm p).mpr ⟨hpG, x, hxδ, hpx⟩, hpx⟩, hyπ⟩

end Tree

end TopologyByExample.Forcing.SplittingCompacta
