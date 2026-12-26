/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinExtension.Basic
public import TopologyByExample.Forcing.BorelGuesses.Model
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Examples.PFAImpliesOCA
import TopologyByExample.Forcing.Layer014
import TopologyByExample.Forcing.Layer026
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.TreePoset.Nodes
import TopologyByExample.Forcing.CoherentNormality.Decide
import TopologyByExample.Forcing.CoherentNormality.Reading
import all TopologyByExample.Forcing.CoherentNormality.SeparationModel

/-!
# Borel guesses are missed after forcing with a Souslin tree

We show that Borel guesses are missed in the extension of any transitive model `N` by a branch of
any Souslin tree `S` of `N`.

Let the relation `C` and the function `f` belong to the extension. Choose for each countable
ordinal `g` a level `z(g)` of the tree, above `g`, whose nodes decide `f(g)` and the restriction of
`C` to an ordinal above `f(g)`. The set `A` consists of the ordinals `g` for which the branch takes
the value `1` at the coordinate `z(g)`. Let `v` be a solution of the equations given by `C`. Each
node has an extension which decides the finite members of `v`. Let `g` be greater than the length
of this extension. A node of length `z(g)` above it decides the restriction of `C`, and so by
recursion it decides whether `f(g)` belongs to `v`. It does not decide whether `g` belongs to `A`,
and one of its two immediate successors forces that `A` and the preimage of `v` differ at `g`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree PureDelta0

/-- Two solutions of equations which have the same finite members agree on each countable
ordinal on which the equations agree. -/
theorem SolvesEquations.mem_iff_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {C C' v v' η : ZFSet.{u}} (hη : η ∈ aleph1In M)
    (h : SolvesEquations (aleph1In M) ZFSet.omega C v)
    (h' : SolvesEquations (aleph1In M) ZFSet.omega C' v')
    (hw : ∀ n ∈ ZFSet.omega, n ∈ v ↔ n ∈ v')
    (hC : ∀ a ∈ η, ∀ c ∈ η, ZFSet.pair c a ∈ C ↔ ZFSet.pair c a ∈ C') :
    ∀ a, a ∈ η → (a ∈ v ↔ a ∈ v') := by
  have ho := isOrdinal_aleph1In (M := M)
  refine fun a ↦ ZFSet.inductionOn a fun a ih ha ↦ ?_
  by_cases haw : a ∈ ZFSet.omega
  · exact hw a haw
  have haκ := ho.isTransitive _ hη ha
  rw [h a haκ haw, h' a haκ haw]
  refine exists_congr fun c ↦ and_congr_right fun hc ↦ ?_
  have hcη := (ho.mem hη).isTransitive _ ha hc
  rw [hC a ha c hcη, ih c hc hcη]

variable {N : CTM.{u}} {S : ZFSet.{u}} {hS : S ∈ N.carrier}
  {hT : IsBinarySouslinTreeIn N.carrier S} {b : Set ZFSet.{u}}
  {E E₁ E₂ E₃ z c d s t g : ZFSet.{u}} {R₁ R₂ R₃ : Set ZFSet.{u} → ZFSet.{u}}

local notation "κ" => aleph1In N.carrier

local notation "w" => ZFSet.omega

namespace CoherentNormality

/-- The value of a name is read from the branch. -/
private theorem exists_reading_of_name {σ Z : ZFSet.{u}} (hσ : σ ∈ N.carrier)
    (hσn : IsName (b3SouslinTreePoset S hS hT).P σ) (hZ : Z ∈ N.carrier) :
    ∃ E, Reading N hS hT Z E fun b ↦ val b σ := by
  let P := b3SouslinTreePoset S hS hT
  let R (p z : ZFSet.{u}) := z ∈ Z ∧ ForcesMem P p (check P.one z) σ
  have hR : Definable2 N.carrier R := (((definable3_forcesMem_check N P hZ).reindex
    (fun | 0 => 1 | 1 => 0 | n => n)).spec hσ).of_iff fun _ _ ↦ Iff.rfl
  have hE (p z) : ZFSet.pair p z ∈ ZFSet.pairSep R S Z ↔
      p ∈ S ∧ z ∈ Z ∧ ForcesMem P p (check P.one z) σ := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h.2⟩, fun ⟨ha, hb, h⟩ ↦ ⟨p, ha, z, hb, rfl, hb, h⟩⟩
  refine ⟨_, pairSep_mem hR hS hZ, hZ, fun s hs t ht h z hz ↦ ?_,
    fun b hb ↦ ⟨σ, hσ, hσn, rfl⟩, fun b hb z hz ↦ ?_⟩
  · obtain ⟨-, hz, h'⟩ := (hE s z).mp hz
    exact (hE t z).mpr ⟨ht, hz, h'.mono ((souslinTreePoset_le_iff N hS hT).mpr ⟨ht, hs, h⟩)⟩
  · have h := truth_mem hb (check_mem P.one_mem (N.model.trans hZ hz)) hσ
      (isName_check P.one_mem_P _) hσn
    rw [val_check hb.one_mem] at h
    exact h.trans ⟨fun ⟨p, hp, h⟩ ↦ ⟨p, hp, (hE p _).mpr ⟨hb.subset hp, hz, h⟩⟩,
      fun ⟨p, hp, h⟩ ↦ ⟨p, hp, ((hE p _).mp h).2.2⟩⟩

/-- A node of the branch forces that the value of the name `τ` solves the equations given by the
value of the name `σ`. -/
private theorem exists_forces_solves {σ τ : ZFSet.{u}} (hσ : σ ∈ N.carrier)
    (hσn : IsName (b3SouslinTreePoset S hS hT).P σ) (hτ : τ ∈ N.carrier)
    (hτn : IsName (b3SouslinTreePoset S hS hT).P τ)
    (hb : IsGeneric (b3SouslinTreePoset S hS hT) b)
    (h : SolvesEquations κ w (val b σ) (val b τ)) :
    ∃ s ∈ b, ∀ b' (_ : IsGeneric (b3SouslinTreePoset S hS hT) b'), s ∈ b' →
      SolvesEquations κ w (val b' σ) (val b' τ) := by
  let P := b3SouslinTreePoset S hS hT
  have hκ : κ ∈ N.carrier := aleph1In_mem
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => check P.one κ | 1 => check P.one w | 2 => σ | _ => τ
  have hd : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ SolvesEquations (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
    ball 0 ((mem 0 2).not.imp ((mem 0 4).iff
      (bex 0 ((pair_mem 0 1 4).and (mem 0 5).not))))
  obtain ⟨s, hs, hf⟩ := hd.toPureFormula.exists_forcing N P hb (ρ := ρ)
    (fun i ↦ by
      rcases i with _ | _ | _ | i
      exacts [check_mem P.one_mem hκ, check_mem P.one_mem omega_mem, hσ, hτ])
    (fun i ↦ by
      rcases i with _ | _ | _ | i
      exacts [isName_check P.one_mem_P _, isName_check P.one_mem_P _, hσn, hτn])
    (by
      change SolvesEquations (val b (check P.one κ)) (val b (check P.one w)) (val b σ) (val b τ)
      rwa [val_check hb.one_mem, val_check hb.one_mem])
  refine ⟨s, hs, fun b' hb' h ↦ ?_⟩
  have : SolvesEquations (val b' (check P.one κ)) (val b' (check P.one w)) (val b' σ)
    (val b' τ) := hf b' hb' h
  rwa [val_check hb'.one_mem, val_check hb'.one_mem] at this

/-- The node `s` is longer than `g` and `d` and, if it lies above `d`, it decides the value at `g`
of the function read from `E₂` and the restriction to a larger ordinal of the relation read from
`E₁`. -/
private def Settles₂ (κ' S E₁ E₂ d g s : ZFSet.{u}) : Prop :=
  g ∈ dom s ∧ dom d ∈ dom s ∧ (d ⊆ s → ∃ η ∈ κ', (∃ δ ∈ η, ZFSet.pair s (ZFSet.pair g δ) ∈ E₂) ∧
    ∀ a ∈ η, ∀ c ∈ η, ZFSet.pair s (ZFSet.pair c a) ∈ E₁ ∨
      ∀ t ∈ S, s ⊆ t → ZFSet.pair t (ZFSet.pair c a) ∉ E₁)

/-- A choice of levels whose nodes decide the function and the relation. -/
private theorem exists_heights₂ (r₁ : Reading N hS hT (ZFSet.prod κ κ) E₁ R₁)
    (r₂ : Reading N hS hT (ZFSet.prod κ κ) E₂ R₂) (hd : d ∈ S)
    (hf : ∀ b (_ : IsGeneric (b3SouslinTreePoset S hS hT) b), d ∈ b → ZFSet.IsFunc κ κ (R₂ b)) :
    ∃ z ∈ N.carrier, ZFSet.IsFunc κ κ z ∧ ∀ g γ, ZFSet.pair g γ ∈ z →
      ∀ s ∈ S, γ ⊆ dom s → Settles₂ κ S E₁ E₂ d g s := by
  have hκ : κ ∈ N.carrier := aleph1In_mem
  have hE₁ := r₁.mem
  have hE₂ := r₂.mem
  have hdN := trans hS hd
  refine Singular.select_rel hκ hκ (by unfold Settles₂; zfdef) fun g hg ↦ ?_
  have hgN := trans hκ hg
  refine hT.exists_level hS (by unfold Settles₂; zfdef) (fun s hs t ht hst h ↦ ?_)
    fun s hs ↦ ?_
  · refine ⟨finSeqs_subset_dom_of_subset hst h.1, finSeqs_subset_dom_of_subset hst h.2.1, fun hdt ↦
    ?_⟩
    have hds := TreePoset.subset_of_dom (TreePoset.tree_isFunction hT ht) hdt hst
      ((isOrdinal_aleph1In.mem (hT.isOrdinal_dom hs)).isTransitive _ h.2.1)
    obtain ⟨η, hη, ⟨δ, hδ, h₂⟩, h₁⟩ := h.2.2 hds
    exact ⟨η, hη, ⟨δ, hδ, r₂.mono s hs t ht hst _ h₂⟩, fun a ha c hc ↦
      (h₁ a ha c hc).imp (r₁.mono s hs t ht hst _) fun h u hu htu ↦
        h u hu fun _ hx ↦ htu (hst hx)⟩
  obtain ⟨t, ht, hst, hgt⟩ := exists_long hT hs (succ_mem hg)
  obtain ⟨u, hu, htu, hdu⟩ := exists_long hT ht (succ_mem (hT.isOrdinal_dom hd))
  have hgu := finSeqs_subset_dom_of_subset htu (hgt (ZFSet.mem_insert _ _))
  have hdu := hdu (ZFSet.mem_insert _ _)
  by_cases h : d ⊆ u
  swap
  · exact ⟨u, hu, fun _ h ↦ htu (hst h), hgu, hdu, fun h' ↦ (h h').elim⟩
  obtain ⟨b, hb, hdown⟩ := exists_branch hS hT hu
  have hub := hdown u hu fun _ h ↦ h
  obtain ⟨δ, hδ, -⟩ := (hf b hb (hdown d hd h)).2 g hg
  have hz := (hf b hb (hdown d hd h)).1 hδ
  obtain ⟨p, hp, hpE⟩ := (r₂.read b hb _ hz).mp hδ
  obtain ⟨q, hq, huq, hpq⟩ : ∃ q ∈ S, u ⊆ q ∧ p ⊆ q := by
    rcases (isBranch_of_isGeneric hS hT hb).chain u hub p hp with h | h
    · exact ⟨p, hb.subset hp, h, fun _ h ↦ h⟩
    · exact ⟨u, hu, fun _ h ↦ h, h⟩
  have hη := succ_mem (ZFSet.pair_mem_prod.mp hz).2
  have hηN := trans hκ hη
  have hηc := isCountableIn_of_mem_aleph1In hη
  obtain ⟨x, hx, hqx, h'⟩ := hT.exists_settling hS (prod_mem hηN hηN)
    (isCountableIn_prod hηN hηN hηc hηc) (P := fun x s ↦ ZFSet.pair s x ∈ E₁) (by zfdef)
    (fun x _ s hs t ht hst h ↦ r₁.mono s hs t ht hst _ h) hq
  exact ⟨x, hx, fun _ h ↦ hqx (huq (htu (hst h))), finSeqs_subset_dom_of_subset hqx
    (finSeqs_subset_dom_of_subset huq hgu),
    finSeqs_subset_dom_of_subset hqx (finSeqs_subset_dom_of_subset huq hdu), fun _ ↦ ⟨_, hη, ⟨δ,
    ZFSet.mem_insert _ _,
      r₂.mono p (hb.subset hp) x hx (fun _ h ↦ hqx (hpq h)) _ hpE⟩,
      fun a ha c hc ↦ h' _ (ZFSet.pair_mem_prod.mpr ⟨hc, ha⟩)⟩⟩

/-- The node `t` forces that the test set and the preimage of the solution differ. -/
private def Differs (κ' S E₂ E₃ z t : ZFSet.{u}) : Prop :=
  ∃ g ∈ κ', ∃ δ ∈ κ', ∃ ζ ∈ κ', ZFSet.pair g ζ ∈ z ∧ ZFSet.pair t (ZFSet.pair g δ) ∈ E₂ ∧
    ((ZFSet.pair ζ (zfNat 1) ∈ t ∧ ∀ u ∈ S, t ⊆ u → ZFSet.pair u δ ∉ E₃) ∨
      (ZFSet.pair ζ (zfNat 0) ∈ t ∧ ZFSet.pair t δ ∈ E₃))

/-- Above a node which forces that the set read from `E₃` is a solution, each node has an extension
which forces the difference. -/
private theorem exists_differs (r₁ : Reading N hS hT (ZFSet.prod κ κ) E₁ R₁)
    (r₂ : Reading N hS hT (ZFSet.prod κ κ) E₂ R₂) (r₃ : Reading N hS hT κ E₃ R₃)
    (hzf : ZFSet.IsFunc κ κ z)
    (hzs : ∀ g γ, ZFSet.pair g γ ∈ z → ∀ s ∈ S, γ ⊆ dom s → Settles₂ κ S E₁ E₂ d g s)
    (hc : c ∈ S) (hdc : d ⊆ c)
    (hsol : ∀ b (_ : IsGeneric (b3SouslinTreePoset S hS hT) b), c ∈ b →
      SolvesEquations κ w (R₁ b) (R₃ b)) :
    ∃ t ∈ S, c ⊆ t ∧ Differs κ S E₂ E₃ z t := by
  have hκ : κ ∈ N.carrier := aleph1In_mem
  have ho := isOrdinal_aleph1In (M := N.carrier)
  have hE₃ := r₃.mem
  -- decide the finite members of the solution
  obtain ⟨q, hq, hcq, hqw⟩ := hT.exists_settling hS omega_mem isCountableIn_omega
    (P := fun x s ↦ ZFSet.pair s x ∈ E₃) (by zfdef)
    (fun x _ s hs t ht hst h ↦ r₃.mono s hs t ht hst _ h) hc
  have hg := succ_mem (hT.isOrdinal_dom hq)
  obtain ⟨ζ, hgζ, -⟩ := hzf.2 _ hg
  have hζ := (ZFSet.pair_mem_prod.mp (hzf.1 hgζ)).2
  -- a node of length `ζ`
  obtain ⟨s, hs, hds, hqs⟩ : ∃ s ∈ S, dom s = ζ ∧ q ⊆ s := by
    obtain ⟨x, hx, hqx, hζx⟩ := exists_long hT hq hζ
    obtain ⟨y, hy, hdy, hyx⟩ := TreePoset.exists_restrict hT hx hζ hζx
    have h := (hzs _ ζ hgζ y hy (hdy ▸ fun _ h ↦ h)).1
    exact ⟨y, hy, hdy, TreePoset.subset_of_dom (TreePoset.tree_isFunction hT hx) hqx hyx
      ((ho.mem (hT.isOrdinal_dom hy)).isTransitive _
        ((ho.mem (hT.isOrdinal_dom hy)).isTransitive _ h (ZFSet.mem_insert _ _)))⟩
  have hcs : c ⊆ s := fun _ h ↦ hqs (hcq h)
  obtain ⟨-, -, h⟩ := hzs _ ζ hgζ s hs (hds ▸ fun _ h ↦ h)
  obtain ⟨η, hη, ⟨δ, hδ, hsδ⟩, hsC⟩ := h fun _ h ↦ hcs (hdc h)
  have hηκ {x} (hx : x ∈ η) : x ∈ κ := ho.isTransitive _ hη hx
  -- the immediate successors of `s` have extensions which decide the solution at `δ`
  have hext {ε} (hε : ε ∈ zfNat.{u} 2) : ∃ t ∈ S, s ⊆ t ∧ ZFSet.pair ζ ε ∈ t ∧
      r₃.Decides t δ := by
    have hs₁ := hT.2.2.2.1 s hs ε hε
    rw [hds] at hs₁
    by_cases h : ∃ t ∈ S, insert (ZFSet.pair ζ ε) s ⊆ t ∧ ZFSet.pair t δ ∈ E₃
    · obtain ⟨t, ht, hst, h⟩ := h
      exact ⟨t, ht, fun _ h ↦ hst (ZFSet.mem_insert_of_mem _ h), hst (ZFSet.mem_insert _ _),
        .inl h⟩
    · push Not at h
      exact ⟨_, hs₁, fun _ h ↦ ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert _ _, .inr h⟩
  obtain ⟨t₀, ht₀, hst₀, hζ₀, hD₀⟩ := hext (mem_zfNat_two.mpr (.inl rfl))
  obtain ⟨t₁, ht₁, hst₁, hζ₁, hD₁⟩ := hext (mem_zfNat_two.mpr (.inr rfl))
  -- they decide it in the same way
  have hiff : ZFSet.pair t₀ δ ∈ E₃ ↔ ZFSet.pair t₁ δ ∈ E₃ := by
    obtain ⟨b₀, hb₀, h₀⟩ := exists_branch hS hT ht₀
    obtain ⟨b₁, hb₁, h₁⟩ := exists_branch hS hT ht₁
    have hs₀ := h₀ s hs hst₀
    have hs₁ := h₁ s hs hst₁
    have hdec {n} (hn : n ∈ w) : r₃.Decides s n := r₃.decides_mono hq hs hqs (hqw n hn)
    rw [← r₃.mem_iff hb₀ (h₀ t₀ ht₀ fun _ h ↦ h) (hηκ hδ) hD₀,
      ← r₃.mem_iff hb₁ (h₁ t₁ ht₁ fun _ h ↦ h) (hηκ hδ) hD₁]
    refine (hsol b₀ hb₀ (h₀ c hc fun _ h ↦ hst₀ (hcs h))).mem_iff_mem hη
      (hsol b₁ hb₁ (h₁ c hc fun _ h ↦ hst₁ (hcs h))) (fun n hn ↦ ?_) (fun a ha c hc ↦ ?_) δ hδ
    · have hnκ := omega_subset_aleph1In (M := N.carrier) hn
      rw [r₃.mem_iff hb₀ hs₀ hnκ (hdec hn), r₃.mem_iff hb₁ hs₁ hnκ (hdec hn)]
    · have hz := ZFSet.pair_mem_prod.mpr ⟨hηκ hc, hηκ ha⟩
      rw [r₁.mem_iff hb₀ hs₀ hz (hsC a ha c hc), r₁.mem_iff hb₁ hs₁ hz (hsC a ha c hc)]
  by_cases h : ZFSet.pair t₀ δ ∈ E₃
  · exact ⟨t₀, ht₀, fun _ h ↦ hst₀ (hcs h), _, hg, δ, hηκ hδ, ζ, hζ, hgζ,
      r₂.mono s hs t₀ ht₀ hst₀ _ hsδ, .inr ⟨hζ₀, h⟩⟩
  · exact ⟨t₁, ht₁, fun _ h ↦ hst₁ (hcs h), _, hg, δ, hηκ hδ, ζ, hζ, hgζ,
      r₂.mono s hs t₁ ht₁ hst₁ _ hsδ, .inl ⟨hζ₁, hD₁.resolve_left (mt hiff.mpr h)⟩⟩

end CoherentNormality

open CoherentNormality

/-- **Borel guesses are missed after forcing with a Souslin tree.** -/
theorem borelGuessesMissedIn_extend (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) :
    BorelGuessesMissedIn (N.extend _ hb).carrier := by
  intro C hC f hf hff
  rw [ccc_aleph1In_eq N _ (b3SouslinTreePoset_hasCCC S hS hT) hb] at hff ⊢
  have hNK : N.carrier ⊆ (N.extend _ hb).carrier := subset_genericExtension _ hb.one_mem
  have hκ : κ ∈ N.carrier := aleph1In_mem
  have hκK := hNK hκ
  have h1K := hNK (trans omega_mem (zfNat_mem_omega.{u} 1))
  have h1N : zfNat.{u} 1 ∈ N.carrier := trans omega_mem (zfNat_mem_omega 1)
  have h0N : zfNat.{u} 0 ∈ N.carrier := trans omega_mem (zfNat_mem_omega 0)
  have hbr := isBranch_of_isGeneric hS hT hb
  have hκκ := prod_mem hκ hκ
  obtain ⟨σ, hσ, hσn, rfl⟩ := hC
  obtain ⟨E₁, r₁⟩ := exists_reading_of_name (hS := hS) (hT := hT) hσ hσn hκκ
  obtain ⟨E₂, R₂, r₂, rfl, d, hd, hfd⟩ := exists_reading
    (Φ := fun _ κ' _ A ↦ ZFSet.IsFunc κ' κ' A) (PureDelta0.isFunc 0 0 2).toPureFormula
    hb hκ omega_mem hκκ hf hff
  obtain ⟨z, hz, hzf, hzs⟩ := exists_heights₂ r₁ r₂ (hb.subset hd) hfd
  have hzK := hNK hz
  let B := genericSet (b3SouslinTreePoset S hS hT) b
  have hB : B ∈ (N.extend _ hb).carrier := genericSet_mem_genericExtension _ hb.toIsFilter
  have hBm {s} : s ∈ B ↔ s ∈ b := mem_genericSet hb.subset
  let A := ZFSet.sep (fun g ↦ ∃ s ∈ B, ∃ γ ∈ κ,
    ZFSet.pair g γ ∈ z ∧ ZFSet.pair γ (zfNat 1) ∈ s) κ
  have hA : A ∈ (N.extend _ hb).carrier := sep_mem_of_definable (by zfdef) hκK
  refine ⟨A, hA, ZFSet.sep_subset, fun v hv hvκ hsol ↦ ?_⟩
  obtain ⟨τ, hτ, hτn, rfl⟩ := hv
  obtain ⟨E₃, r₃⟩ := exists_reading_of_name (hS := hS) (hT := hT) hτ hτn hκ
  obtain ⟨e, he, hsol⟩ := exists_forces_solves hσ hσn hτ hτn hb hsol
  have hE₂ := r₂.mem
  have hE₃ := r₃.mem
  obtain ⟨s₀, hs₀, h₂, h₃⟩ : ∃ s₀ ∈ b, d ⊆ s₀ ∧ e ⊆ s₀ := by
    rcases hbr.chain d hd e he with h | h
    exacts [⟨e, he, h, fun _ h ↦ h⟩, ⟨d, hd, fun _ h ↦ h, h⟩]
  obtain ⟨t, ht, g, hg, δ, hδ, ζ, hζ, hgζ, htδ, hcase⟩ :=
    (meets_or_avoids hb hs₀ (Q := Differs κ S E₂ E₃ z)
      (by unfold Differs; zfdef)).resolve_right fun ⟨c, hc, h₀c, hcn⟩ ↦ by
        obtain ⟨t, ht, hct, h⟩ := exists_differs r₁ r₂ r₃ hzf hzs (hb.subset hc)
          (fun _ h ↦ h₀c (h₂ h)) fun b' hb' h ↦ hsol b' hb'
            ((isBranch_of_isGeneric hS hT hb').down c h e (hb.subset he) fun _ h ↦ h₀c (h₃ h))
        exact hcn t ht hct h
  refine ⟨g, hg, δ, hδ, r₂.of_mem hb ht (ZFSet.pair_mem_prod.mpr ⟨hg, hδ⟩) htδ, fun h ↦ ?_⟩
  rcases hcase with ⟨h₁, h'⟩ | ⟨h₀, h'⟩
  · have hgA : g ∈ A := ZFSet.mem_sep.mpr ⟨hg, t, hBm.mpr ht, ζ, hζ, hgζ, h₁⟩
    exact h' t (hb.subset ht) (fun _ h ↦ h) ((r₃.mem_iff hb ht hδ (.inr h')).mp (h.mp hgA))
  · obtain ⟨-, s, hs, γ, -, hgγ, hs₁⟩ := ZFSet.mem_sep.mp (h.mpr (r₃.of_mem hb ht hδ h'))
    obtain rfl := (isFunction_of_isFunc hzf).2 _ _ _ hgγ hgζ
    have h01 : zfNat.{u} 1 = zfNat 0 := by
      rcases hbr.chain s (hBm.mp hs) t ht with hst | hst
      · exact (TreePoset.tree_isFunction hT (hb.subset ht)).2 _ _ _ (hst hs₁) h₀
      · exact (TreePoset.tree_isFunction hT (hb.subset (hBm.mp hs))).2 _ _ _ hs₁ (hst h₀)
    exact absurd (zfNat_injective h01) one_ne_zero

end TopologyByExample.Forcing
