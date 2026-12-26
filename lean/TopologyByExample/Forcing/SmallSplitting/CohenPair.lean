/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinExtension.Profile
public import TopologyByExample.Forcing.SmallSplitting.CohenReal
import TopologyByExample.Forcing.FiniteNorm.Decide
import TopologyByExample.Forcing.IndependentSplitting.Extension
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer015
import TopologyByExample.Forcing.Precaliber.Complex
import TopologyByExample.Forcing.SmallSplitting.TreeAntichain
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.SmallSplitting.CohenTree

/-!
# Adding a Cohen real adds two Souslin trees whose product is ccc

The even and the odd places of a Cohen real give two Souslin trees along the same coherent
injections. The product of these trees satisfies the countable chain condition
(`souslinPairIn_extend`): two members of the trees have extensions of equal length, and a single
finite set describes both of them. So an uncountable set of pairs has an uncountable set of codes,
and by genericity two of these codes belong to compatible pairs.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CohenTree

open TransitiveModel FilterMiller CccPrecaliber CohenReal SouslinPair

variable {N : Set ZFSet.{u}} [TransitiveModel N] {e : ZFSet.{u} → ZFSet.{u} → ℕ} {C : Set ℕ}
  {α σ η τ β t s : ZFSet.{u}} {i : ℕ}

/-- The sequence `t` is an initial segment of the function given by `σ` and the real along `e α`. -/
private def Below (N : Set ZFSet.{u}) [TransitiveModel N] (C : Set ℕ)
    (e : ZFSet.{u} → ZFSet.{u} → ℕ) (i : ℕ) (t α σ : ZFSet.{u}) : Prop :=
  ∀ β ∈ aleph1In N, (ZFSet.pair β (zfNat 1) ∈ t → β ∈ α ∧ Val C e α σ β i) ∧
    (ZFSet.pair β (zfNat 0) ∈ t → β ∈ α ∧ ¬ Val C e α σ β i)

private theorem definable_below (he : Definable3 N (fun n x y ↦ de ℕ n = e x y)) (hC : Real N C) :
    Definable3 N (Below N C e i) := by
  have h0 := empty_mem N
  have h1 := trans (M := N) omega_mem (zfNat_mem_omega 1)
  have h2 := trans (M := N) omega_mem (zfNat_mem_omega 0)
  have hCt := STerm.const hC
  have hm {a : (ℕ → ZFSet.{u}) → ℕ} (ha : FilterMiller.Term N a) :
      DefinablePred N (fun ρ ↦ a ρ ∈ C) := Term.mem ha hCt
  unfold Below Val
  tvdef [pred_dec, natFun₂ he, hm]

/-- Two initial segments of functions which agree are comparable. -/
private theorem Below.comparable (hα : α ∈ aleph1In N) (hη : η ∈ aleph1In N) (ht : Bin α t)
    (hs : Bin η s) {γ γ' : ZFSet.{u}} (h : Below N C e i t γ σ) (h' : Below N C e i s γ' τ)
    (hv : ∀ β ∈ γ, Val C e γ σ β i ↔ Val C e γ' τ β i) : t ⊆ s ∨ s ⊆ t := by
  have hO := isOrdinal_aleph1In (M := N)
  have key : ∀ β b c, ZFSet.pair β b ∈ t → ZFSet.pair β c ∈ s → b = c := by
    intro β b c hb hc
    have hβ := hO.isTransitive _ hα (ht.idx hb)
    rcases mem_zfNat_two.mp (ht.digit hb) with rfl | rfl <;>
      rcases mem_zfNat_two.mp (hs.digit hc) with rfl | rfl
    · rfl
    · obtain ⟨h1, h2⟩ := (h β hβ).2 hb
      exact (h2 ((hv β h1).mpr ((h' β hβ).1 hc).2)).elim
    · obtain ⟨h1, h2⟩ := (h β hβ).1 hb
      exact (((h' β hβ).2 hc).2 ((hv β h1).mp h2)).elim
    · rfl
  have main {α η t s : ZFSet.{u}} (ht : Bin α t) (hs : Bin η s) (h : α ⊆ η)
      (key : ∀ β b c, ZFSet.pair β b ∈ t → ZFSet.pair β c ∈ s → b = c) : t ⊆ s := fun z hz ↦ by
    obtain ⟨β, hβ, b, -, rfl⟩ := ht.cases hz
    obtain ⟨c, hc⟩ := hs.total (h hβ)
    rwa [key β b c hz hc]
  rcases ZFSet.IsOrdinal.mem_trichotomous (hO.mem hα) (hO.mem hη) with h | h | h
  · exact .inl (main ht hs ((hO.mem hη).isTransitive _ h) key)
  · exact .inl (main ht hs (h ▸ fun _ h ↦ h) key)
  · exact .inr (main hs ht ((hO.mem hα).isTransitive _ h) fun β b c hb hc ↦ (key β c b hc hb).symm)

/-- Two members of the trees have a common code. -/
private theorem exists_code (he : Definable3 N (fun n x y ↦ de ℕ n = e x y)) (hC : Real N C)
    (hcoh : ∀ α ∈ aleph1In N, ∀ γ ∈ α, {β | β ∈ γ ∧ e α β ≠ e γ β}.Finite)
    (ht : t ∈ tree N C e 0) (hs : s ∈ tree N C e 1) :
    ∃ α σ, ZFSet.pair α σ ∈ pairs N ∧ Below N C e 0 t α σ ∧ Below N C e 1 s α σ := by
  classical
  have hO := isOrdinal_aleph1In (M := N)
  have hP := prod_mem (aleph1In_mem (M := N)) omega_mem
  have h0 : (0 : ℕ) < 2 := by omega
  have h1 : (1 : ℕ) < 2 := by omega
  obtain ⟨-, α₀, hα₀, hb₀, -⟩ := (mem_tree h0).mp ht
  obtain ⟨-, α₁, hα₁, hb₁, -⟩ := (mem_tree h1).mp hs
  obtain ⟨α, hα, hl₀, hl₁⟩ : ∃ α ∈ aleph1In N, α₀ ⊆ α ∧ α₁ ⊆ α := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hO.mem hα₀) (hO.mem hα₁) with h | h | h
    · exact ⟨α₁, hα₁, (hO.mem hα₁).isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨α₁, hα₁, h ▸ fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨α₀, hα₀, fun _ h ↦ h, (hO.mem hα₀).isTransitive _ h⟩
  -- extensions of length `α`
  have ext {i : ℕ} (hi : i < 2) {t α₀ : ZFSet.{u}} (ht : t ∈ tree N C e i) (hb : Bin α₀ t)
      (hl : α₀ ⊆ α) : ∃ t', t ⊆ t' ∧ Bin α t' ∧
        {β | β ∈ α ∧ ¬ (ZFSet.pair β (zfNat 1) ∈ t' ↔ 2 * e α β + i ∈ C)}.Finite := by
    obtain ⟨t', ht', hd, htt⟩ := (normalTree_tree hi he hC hcoh).2.2.2.2 t ht α hα
      (by rwa [hb.dom_eq])
    obtain ⟨-, α', hα', hb', hf⟩ := (mem_tree hi).mp ht'
    obtain rfl : α' = α := hb'.dom_eq.symm.trans hd
    exact ⟨t', htt, hb', hf⟩
  obtain ⟨t', htt, htb, htf⟩ := ext h0 ht hb₀ hl₀
  obtain ⟨s', hss, hsb, hsf⟩ := ext h1 hs hb₁ hl₁
  let w (i : ℕ) : ZFSet.{u} := if i = 0 then t' else s'
  let F : Set (ZFSet.{u} × ℕ) := {x | x.1 ∈ α ∧ x.2 < 2 ∧
    ¬ (ZFSet.pair x.1 (zfNat 1) ∈ w x.2 ↔ 2 * e α x.1 + x.2 ∈ C)}
  have hF : F.Finite := by
    refine ((htf.image fun β ↦ (β, 0)).union (hsf.image fun β ↦ (β, 1))).subset ?_
    rintro ⟨β, i⟩ ⟨hβ, hi, h⟩
    match i, hi with
    | 0, _ => exact .inl ⟨β, ⟨hβ, h⟩, rfl⟩
    | 1, _ => exact .inr ⟨β, ⟨hβ, h⟩, rfl⟩
  let g (x : ZFSet.{u} × ℕ) : ZFSet.{u} := ZFSet.pair x.1 (en (Nat.pair x.2
    (if ZFSet.pair x.1 (zfNat 1) ∈ w x.2 then 1 else 0)))
  obtain ⟨σ, hσ, hσm⟩ := IndependentSplitting.exists_fin hP (hF.image g) (by
    rintro _ ⟨x, hx, rfl⟩
    exact ZFSet.pair_mem_prod.mpr ⟨hO.isTransitive _ hα hx.1, en_mem_omega _⟩)
  have hdec {β : ZFSet.{u}} {i v : ℕ} : Dec σ β i v ↔
      (β, i) ∈ F ∧ v = if ZFSet.pair β (zfNat 1) ∈ w i then 1 else 0 := by
    refine (hσm _).trans ⟨fun ⟨⟨β', i'⟩, h, he⟩ ↦ ?_, fun ⟨h, he⟩ ↦ ⟨_, h, by rw [he]⟩⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h3, h4⟩ := Nat.pair_eq_pair.mp (en_injective (α := ℕ) h2)
    dsimp only at h1 h3 h4
    subst h1 h3
    exact ⟨h, h4.symm⟩
  have hval {β : ZFSet.{u}} (hβ : β ∈ α) {i : ℕ} (hi : i < 2) :
      ZFSet.pair β (zfNat 1) ∈ w i ↔ Val C e α σ β i := by
    have hFi : (β, i) ∈ F ↔ ¬ (ZFSet.pair β (zfNat 1) ∈ w i ↔ 2 * e α β + i ∈ C) :=
      ⟨fun h ↦ h.2.2, fun h ↦ ⟨hβ, hi, h⟩⟩
    unfold Val
    rw [hdec, hdec, hFi]
    by_cases h1 : ZFSet.pair β (zfNat 1) ∈ w i <;> by_cases h2 : 2 * e α β + i ∈ C <;>
      simp [h1, h2]
  have below {i : ℕ} (hi : i < 2) {t : ZFSet.{u}} (ht : t ⊆ w i) (hb : Bin α (w i)) :
      Below N C e i t α σ := fun β _ ↦
    ⟨fun h ↦ ⟨hb.idx (ht h), (hval (hb.idx (ht h)) hi).mp (ht h)⟩, fun h ↦
      ⟨hb.idx (ht h), fun h' ↦ zfNat_zero_ne_zfNat_one
        (hb.uniq (ht h) ((hval (hb.idx (ht h)) hi).mpr h'))⟩⟩
  refine ⟨α, σ, mem_pairs.mpr ⟨hα, hσ, fun z hz ↦ ?_⟩, below h0 htt htb, below h1 hss hsb⟩
  obtain ⟨x, hx, rfl⟩ := (hσm z).mp hz
  exact ⟨x.1, hx.1, x.2, _, hx.2.1, by split_ifs <;> omega, rfl⟩

/-- **Adding a Cohen real adds two Souslin trees whose product satisfies the countable chain
condition.** -/
theorem souslinPairIn_extend (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (realPoset M.carrier) G) : SouslinPairIn (M.extend _ hG).carrier := by
  obtain ⟨e, he, hinj, hcoh⟩ := exists_coherent M.carrier
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := fun _ hx ↦
    subset_genericExtension _ hG.one_mem hx
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ realPoset_hasCCC hG
  have heN := he _ hsub
  have hC := real_real M hG
  have hcohN := h1 ▸ hcoh
  have hS (i : ℕ) (hi : i < 2) := isBinarySouslinTreeIn_tree M hG he hinj hcoh hi
  have hT (i : ℕ) := tree_mem (i := i) heN hC
  refine ⟨_, _, hT 0, hT 1, hS 0 (by omega), hS 1 (by omega), fun A hA hanti ↦ ?_⟩
  by_contra hAu
  have hP := prod_mem (aleph1In_mem (M := M.carrier)) omega_mem
  have hOm := aleph1In_mem (M := (M.extend _ hG).carrier)
  have hFm := fin_mem (M := (M.extend _ hG).carrier)
  have hZ := pairs_mem (M := M.carrier)
  have hT0 := hT 0
  have hT1 := hT 1
  have hb0 := definable_below (i := 0) heN hC
  have hb1 := definable_below (i := 1) heN hC
  have hpairs : pairs (M.extend _ hG).carrier ⊆ pairs M.carrier := fun x hx ↦ by
    obtain ⟨α, hα, σ, hσ, rfl, hp⟩ := ZFSet.mem_pairSep.mp hx
    refine mem_pairs.mpr ⟨h1 ▸ hα, ?_, hp⟩
    exact IndependentSplitting.fin_of_subset hP (finite_of_mem_fin (prod_mem hOm omega_mem) hσ)
      (h1 ▸ ((mem_b3FinSubsetsIn (prod_mem hOm omega_mem)).mp hσ).2.1)
  let R (a x : ZFSet.{u}) : Prop := ∃ t ∈ tree (M.extend _ hG).carrier (real G) e 0,
    ∃ s ∈ tree (M.extend _ hG).carrier (real G) e 1, a = ZFSet.pair t s ∧
      ∃ α ∈ aleph1In (M.extend _ hG).carrier, ∃ σ ∈ b3FinSubsetsIn (M.extend _ hG).carrier
        (ZFSet.prod (aleph1In (M.extend _ hG).carrier) ZFSet.omega), x = ZFSet.pair α σ ∧
          Below (M.extend _ hG).carrier (real G) e 0 t α σ ∧
            Below (M.extend _ hG).carrier (real G) e 1 s α σ
  have hR : Definable2 (M.extend _ hG).carrier R := by
    unfold R
    tvdef [hb0, hb1]
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hA (hsub hZ) hR fun a ha ↦ by
    obtain ⟨t, ht, s, hs, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 ha)
    obtain ⟨α, σ, hp, h, h'⟩ := exists_code heN hC hcohN ht hs
    obtain ⟨hα, hσ, -⟩ := mem_pairs.mp hp
    exact ⟨_, hpairs hp, t, ht, s, hs, rfl, α, hα, σ, hσ, rfl, h, h'⟩
  -- members of the antichain with codes which agree are equal
  have hcompat {a a' α σ η τ : ZFSet.{u}} (ha : a ∈ A) (ha' : a' ∈ A)
      (hx : R a (ZFSet.pair α σ)) (hx' : R a' (ZFSet.pair η τ))
      (hv : ∀ β ∈ α, ∀ i < 2, Val (real G) e α σ β i ↔ Val (real G) e η τ β i) : a = a' := by
    obtain ⟨t, ht, s, hs, rfl, α₁, -, σ₁, -, hx, hbt, hbs⟩ := hx
    obtain ⟨t', ht', s', hs', rfl, α₂, -, σ₂, -, hx', hbt', hbs'⟩ := hx'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hx'
    by_contra hne
    have key {i : ℕ} (hi : i < 2) {t t' : ZFSet.{u}}
        (ht : t ∈ tree (M.extend _ hG).carrier (real G) e i)
        (ht' : t' ∈ tree (M.extend _ hG).carrier (real G) e i)
        (hb : Below (M.extend _ hG).carrier (real G) e i t α σ)
        (hb' : Below (M.extend _ hG).carrier (real G) e i t' η τ) :
        ∃ r ∈ tree (M.extend _ hG).carrier (real G) e i, t ⊆ r ∧ t' ⊆ r := by
      obtain ⟨-, γ, hγ, hbin, -⟩ := (mem_tree hi).mp ht
      obtain ⟨-, γ', hγ', hbin', -⟩ := (mem_tree hi).mp ht'
      rcases hb.comparable hγ hγ' hbin hbin' hb' fun β hβ ↦ hv β hβ i hi with h | h
      · exact ⟨t', ht', h, fun _ h ↦ h⟩
      · exact ⟨t, ht, fun _ h ↦ h, h⟩
    obtain ⟨r, hr, h1, h2⟩ := key (by omega) ht ht' hbt hbt'
    obtain ⟨r', hr', h3, h4⟩ := key (by omega) hs hs' hbs hbs'
    refine hanti.2 _ ha _ ha' hne ⟨ZFSet.pair r r', ZFSet.pair_mem_prod.mpr ⟨hr, hr'⟩, ?_, ?_⟩
    · exact b3ProdPoset_le_iff.mpr ⟨hr, hr', ht, hs, (b3SouslinTreePoset_le_iff _ _).mpr
        ⟨hr, ht, h1⟩, (b3SouslinTreePoset_le_iff _ _).mpr ⟨hr', hs, h3⟩⟩
    · exact b3ProdPoset_le_iff.mpr ⟨hr, hr', ht', hs', (b3SouslinTreePoset_le_iff _ _).mpr
        ⟨hr, ht', h2⟩, (b3SouslinTreePoset_le_iff _ _).mpr ⟨hr', hs', h4⟩⟩
  let Y := ZFSet.sep (fun x ↦ ∃ a ∈ A, ZFSet.pair a x ∈ F) (pairs M.carrier)
  have hY : Y ∈ (M.extend _ hG).carrier := sep_mem_of_definable (by tvdef) (hsub hZ)
  have hFR {a x : ZFSet.{u}} (ha : a ∈ A) (h : ZFSet.pair a x ∈ F) : R a x :=
    apply_eq_of_mem (isFunction_of_isFunc hFf) h ▸ hFs a ha
  have hYu : ¬ IsCountableIn (M.extend _ hG).carrier Y := fun hc ↦ by
    refine hAu (isCountableIn_of_injective (R := fun x a ↦ ZFSet.pair a x ∈ F) hA hY hc (by tvdef)
      (fun a ha ↦ ?_) fun x hx a ha a' ha' h h' ↦ ?_)
    · obtain ⟨x, hx, -⟩ := hFf.2 a ha
      exact ⟨x, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hFf.1 hx)).2, a, ha, hx⟩, hx⟩
    · obtain ⟨α, -, σ, -, rfl, -⟩ := ZFSet.mem_pairSep.mp (ZFSet.mem_sep.mp hx).1
      exact hcompat ha ha' (hFR ha h) (hFR ha' h') fun _ _ _ _ ↦ Iff.rfl
  obtain ⟨α, σ, η, τ, h2, h3, hαη, hv⟩ :=
    exists_agree M hG (he _ subset_rfl) hinj hcoh hY ZFSet.sep_subset hYu
  obtain ⟨-, a, ha, h2⟩ := ZFSet.mem_sep.mp h2
  obtain ⟨-, a', ha', h3⟩ := ZFSet.mem_sep.mp h3
  obtain rfl := hcompat ha ha' (hFR ha h2) (hFR ha' h3) hv
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hFf).2 _ _ _ h2 h3)
  exact ZFSet.mem_irrefl _ hαη

end TopologyByExample.Forcing.CohenTree
