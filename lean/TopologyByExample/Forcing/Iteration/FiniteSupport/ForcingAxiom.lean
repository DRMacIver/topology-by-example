/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneUnions
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.Iteration.FiniteSupport.BoundedPreorder
public import TopologyByExample.Forcing.Iteration.FiniteSupport.LateNames
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.Iteration.FiniteSupport.Transfer
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Forcing axioms in the final models of finite support iterations

* `FSFrame.exists_filter`: the forcing axiom for a class of names. The bookkeeping function uses the
  names which are in the class at all late stages.
* `FSFrame.cccPreorders_good`: a name whose values are preorders with bounded antichains is used.
* `FSFrame.cccPreorders_exists_filter`: the forcing axiom for a class of posets of size `ℵ₁` that is
  given by the existence of a witness with a first-order property.
* `FSFrame.cccPreorders_martinAxiomAleph1In`: Martin's axiom at `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

namespace FSFrame

variable {M : CTM.{u}} {I : FSFrame M.carrier} {book κ : ZFSet.{u}}
  (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)

/-- Suppose that the book uses each name which satisfies `A` at all late stages, and that `F` names
a preorder `l` on `W` which is used and satisfies `A` at all late stages. In the final model there
is a directed set for `l` which meets the sections of a relation on `W` if they are dense. -/
theorem exists_directed (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ) (hL : I.Long κ)
    (hWκ : HasInjectionIn M.carrier (ZFSet.prod I.W I.W) κ)
    (hc : HasCCC M.carrier (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)))
    {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hhit : ∀ F ∈ I.names, ∀ α₀ ∈ I.L, (∀ α ∈ I.L, α₀ ∈ α → A α (I.le book α) F) →
      ∃ α ∈ I.L, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)
    {F l α₀ : ZFSet.{u}} (hF : F ∈ I.names) (hα₀ : α₀ ∈ I.L)
    (hFα : ∀ (α : ZFSet.{u}) (hα : α ∈ I.L), α₀ ∈ α → A α (I.le book α) F ∧
      I.Good α (I.le book α) F ∧ I.eval F (genericSet (I.before hb hbf hα) (I.res G α)) = l)
    {E : ZFSet.{u}} (hE : E ∈ (M.extend _ hG).carrier) (hEW : E ⊆ ZFSet.prod I.W I.W)
    (hEd : ∀ γ ∈ I.W, ∀ ξ ∈ I.W, ∃ η ∈ I.W, ZFSet.pair γ η ∈ E ∧ ZFSet.pair η ξ ∈ l) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ I.W ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ l ∧ ZFSet.pair ζ η ∈ l) ∧
      ∀ γ ∈ I.W, ∃ η ∈ H, ZFSet.pair γ η ∈ E := by
  have hLo := I.L_ord
  obtain ⟨α₁, hα₁, hE1⟩ := I.exists_stage_mem hκ hωκ hL (prod_mem I.W_mem I.W_mem) hWκ hc hG hE
    hEW
  obtain ⟨α₂, hα₂, h02, h12⟩ := I.exists_max hα₀ hα₁
  have late {a α : ZFSet.{u}} (ha : a ∈ I.L) (ha2 : a ⊆ α₂) (hα : α ∈ I.L) (h : α₂ ∈ α) :
      a ∈ α := by
    rcases (hLo.mem ha).mem_trichotomous (hLo.mem hα) with h' | rfl | h'
    · exact h'
    · exact (ZFSet.mem_irrefl _ (ha2 h)).elim
    · exact (ZFSet.mem_asymm h (ha2 h')).elim
  obtain ⟨α, hα, h2α, hbα⟩ := hhit F hF α₂ hα₂ fun α hα h ↦ (hFα α hα (late hα₀ h02 hα h)).1
  obtain ⟨-, hgood, hval⟩ := hFα α hα (late hα₀ h02 hα h2α)
  have hK : IsGeneric (I.before hb hbf hα) (I.res G α) :=
    I.iter_generic_restrict hb hbf (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hα)
      (hLo.isTransitive _ hα) hG
  have hEK := hE1 α hα (late hα₁ h12 hα h2α) hK
  obtain ⟨hH, hHW, -, -, hHd, hHm⟩ := I.stage_filter (hb := hb) (hbf := hbf) hα
    (ZFSet.mem_insert _ _) hα (hbα.symm ▸ hgood) hG hK
  rw [hbα, hval] at hHd hHm
  refine ⟨_, hH, hHW, hHd, fun γ hγ ↦ ?_⟩
  have hWK : I.W ∈ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem I.W_mem
  have hγK := trans hWK hγ
  have hS : Definable1 (M.extend _ hK).carrier fun ξ ↦ ZFSet.pair γ ξ ∈ E := by zfdef
  obtain ⟨η, hη, hηE⟩ := hHm _ (sep_mem_of_definable hS hWK) fun ξ hξ ↦ by
    obtain ⟨η, hη, h1, h2⟩ := hEd γ hγ ξ hξ
    exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, h1⟩, hη, h2⟩
  exact ⟨η, hη, (ZFSet.mem_sep.mp hηE).2⟩

/-- **The forcing axiom for a class of names.** Suppose that the book uses each name which satisfies
`A` at all late stages. In the final model let `Q` be a poset which injects into `W`, and suppose
that the preorder on `W` induced by some map of `W` onto `Q` has a name which is used and satisfies
`A` at all late stages. Then there is a filter on `Q` which meets each member of a given family of
dense sets which injects into `W`. -/
theorem exists_filter (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ) (hL : I.Long κ)
    (hWκ : HasInjectionIn M.carrier (ZFSet.prod I.W I.W) κ)
    (hc : HasCCC M.carrier (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)))
    {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hhit : ∀ F ∈ I.names, ∀ α₀ ∈ I.L, (∀ α ∈ I.L, α₀ ∈ α → A α (I.le book α) F) →
      ∃ α ∈ I.L, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)
    (Q : ForcingPoset (M.extend _ hG).carrier)
    (hQ : HasInjectionIn (M.extend _ hG).carrier Q.P I.W)
    (hname : ∀ π ∈ (M.extend _ hG).carrier, ZFSet.IsFunc I.W Q.P π → apply π ∅ = Q.one →
      (∀ p ∈ Q.P, ∃ ξ ∈ I.W, apply π ξ = p) → ∃ F ∈ I.names, ∃ α₀ ∈ I.L,
        ∀ (α : ZFSet.{u}) (hα : α ∈ I.L), α₀ ∈ α → A α (I.le book α) F ∧
          I.Good α (I.le book α) F ∧ I.eval F (genericSet (I.before hb hbf hα) (I.res G α)) =
            ZFSet.pairSep (fun ξ η ↦ Q.Le (apply π ξ) (apply π η)) I.W I.W)
    {𝒟 : ZFSet.{u}} (h𝒟 : 𝒟 ∈ (M.extend _ hG).carrier)
    (h𝒟i : HasInjectionIn (M.extend _ hG).carrier 𝒟 I.W) (h𝒟d : ∀ D ∈ 𝒟, Q.IsDense D) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ Q.P ∧ Q.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D := by
  have hW : I.W ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem I.W_mem
  obtain ⟨π, hπ, hπf, hπ0, hπs⟩ := exists_surjection_map_empty Q hW I.zero hQ
  obtain ⟨F, hF, α₀, hα₀, hFα⟩ := hname π hπ hπf hπ0 hπs
  obtain ⟨E, hE, hEW, hEd, hED⟩ := exists_dense_relation Q hW hπ hπf hπs h𝒟 h𝒟i h𝒟d
  have hl {ξ η : ZFSet.{u}} (hξ : ξ ∈ I.W) (hη : η ∈ I.W) : ZFSet.pair ξ η ∈
      ZFSet.pairSep (fun ξ η ↦ Q.Le (apply π ξ) (apply π η)) I.W I.W ↔
        Q.Le (apply π ξ) (apply π η) := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, _, b, _, he, h⟩ ↦ by obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact h,
      fun h ↦ ⟨ξ, hξ, η, hη, rfl, h⟩⟩
  obtain ⟨H', hH', hHW, hHd, hHm⟩ := exists_directed hb hbf hκ hωκ hL hWκ hc hhit hG hF hα₀ hFα hE
    hEW fun γ hγ ξ hξ ↦ by
      obtain ⟨η, hη, h1, h2⟩ := hEd γ hγ ξ hξ
      exact ⟨η, hη, h1, (hl hη hξ).mpr h2⟩
  obtain ⟨H, hH, h1, h2, h3, h4, h5⟩ := exists_filter_of_pullback Q hπ hπf
    (fun ξ hξ η hη ↦ (hl hξ hη).mp) hH' hHW ((hHm ∅ I.zero).imp fun _ h ↦ h.1) hHd
  refine ⟨H, hH, h1, h2, h3, h4, fun D hD ↦ ?_⟩
  obtain ⟨γ, hγ, h⟩ := hED D hD
  obtain ⟨η, hη, hE⟩ := hHm γ hγ
  exact ⟨_, h5 η hη, h η hE⟩

/-- A name whose values are preorders with bounded antichains is used. -/
theorem cccPreorders_good {L : ZFSet.{u}} (hLM : L ∈ M.carrier) (ho : ZFSet.IsOrdinal L)
    (hbf : ZFSet.IsFunc L (cccPreorders hLM ho).names book) {α F : ZFSet.{u}} (hα : α ∈ L)
    (hF : F ∈ (cccPreorders hLM ho).names)
    (h : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric ((cccPreorders hLM ho).before hb hbf hα) K),
      BoundedPreorder (M.extend _ hK).carrier (aleph1In M.carrier) ((cccPreorders hLM ho).eval F
        (genericSet ((cccPreorders hLM ho).before hb hbf hα) K))) :
    (cccPreorders hLM ho).Good α ((cccPreorders hLM ho).le book α) F := by
  let I : FSFrame M.carrier := cccPreorders hLM ho
  have hα' := ZFSet.mem_insert_of_mem L hα
  have hP := cccPreorders_hasCCC hb hLM ho hbf α hα'
  have hpre : NamesPreorder (aleph1In M.carrier) (I.conds α) (I.le book α) ∅ F :=
    (I.iter_isPreorder_iff hb hbf hα' hF).mpr fun K hK ↦ ⟨(h K hK).refl, (h K hK).top,
      fun ξ η ζ h1 h2 ↦ (h K hK).trans ξ (I.mem_eval.mp h1).1 η (I.mem_eval.mp h1).2.1 ζ
        (I.mem_eval.mp h2).2.1 h1 h2⟩
  refine (cccPreorders_good_iff hb hLM ho hbf hα' hP hF).mpr ⟨hpre, fun K hK A hA hanti ↦ ?_⟩
  by_contra hc
  obtain ⟨γ, hγ, hγA⟩ := (h K hK).bounded A hA fun p hp ↦
    ⟨hanti.1 hp, fun q hq hpq ⟨ρ, hρ, h1, h2⟩ ↦ hanti.2 p hp q hq hpq ⟨ρ, hρ, h1, h2⟩⟩
  obtain ⟨ξ, hξ, hγξ⟩ := (unbounded_aleph1_iff_not_isCountableIn_ext M _ hP hK hA hanti.1).mpr hc
    γ hγ
  exact hγA ξ hξ hγξ

/-- **The forcing axiom for a class with witnesses.** Let `Ψ` be a first-order property of a subset
`Z` of `Y₁`, the witness, and a relation `R` on `ω₁`, with parameters from `M`, that implies that
`R` is a preorder with bounded antichains, that passes to smaller models, and for which the full
relation has witnesses in the extensions by all stages. If the book uses each name whose value
always has a witness at late stages, then in the final model each poset of size at most `ℵ₁`, the
order of which has a witness when it is transferred to `ω₁`, has a filter which meets `ℵ₁` given
dense sets. -/
theorem cccPreorders_exists_filter {L : ZFSet.{u}} (hLM : L ∈ M.carrier) (ho : ZFSet.IsOrdinal L)
    (hbf : ZFSet.IsFunc L (cccPreorders hLM ho).names book)
    (hL : (cccPreorders hLM ho).Long (aleph1In M.carrier))
    {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΨ : PureFormula Ψ)
    {σ : ℕ → ZFSet.{u}} (hσ : ∀ i, σ i ∈ M.carrier)
    {Y₁ : ZFSet.{u}} (hY₁ : Y₁ ∈ M.carrier)
    (hY₁κ : HasInjectionIn M.carrier Y₁ (aleph1In M.carrier))
    (hpre : ∀ (N : Set ZFSet.{u}) (R Z : ZFSet.{u}), Z ∈ N → Ψ N (envCons Z (envCons R σ)) →
      BoundedPreorder N (aleph1In M.carrier) R)
    (hdown : ∀ N N' : CTM.{u}, N.carrier ⊆ N'.carrier → ∀ X ∈ N.carrier, ∀ Z ∈ N.carrier,
      Ψ N'.carrier (envCons Z (envCons X σ)) → Ψ N.carrier (envCons Z (envCons X σ)))
    (hfull : ∀ (α : ZFSet.{u}) (hα : α ∈ L) (K : Set ZFSet.{u})
      (hK : IsGeneric ((cccPreorders hLM ho).before hb hbf hα) K), ∃ Z ∈ (M.extend _ hK).carrier,
        Ψ (M.extend _ hK).carrier (envCons Z (envCons
          (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) σ)))
    (hhit : ∀ F ∈ (cccPreorders hLM ho).names, ∀ α₀ ∈ L, (∀ (α : ZFSet.{u}) (hα : α ∈ L), α₀ ∈ α →
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric ((cccPreorders hLM ho).before hb hbf hα) K),
        ∃ Z ∈ (M.extend _ hK).carrier, Ψ (M.extend _ hK).carrier (envCons Z (envCons
          ((cccPreorders hLM ho).eval F (genericSet ((cccPreorders hLM ho).before hb hbf hα) K))
            σ))) →
      ∃ α ∈ L, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric ((cccPreorders hLM ho).poset book hb hbf L (ZFSet.mem_insert _ _)) G)
    (Q : ForcingPoset (M.extend _ hG).carrier)
    (hQ : HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In M.carrier))
    (hwit : ∀ π ∈ (M.extend _ hG).carrier, ZFSet.IsFunc (aleph1In M.carrier) Q.P π →
      apply π ∅ = Q.one → (∀ p ∈ Q.P, ∃ ξ ∈ aleph1In M.carrier, apply π ξ = p) →
      ∃ Z ∈ (M.extend _ hG).carrier, Z ⊆ Y₁ ∧ Ψ (M.extend _ hG).carrier (envCons Z (envCons
        (ZFSet.pairSep (fun ξ η ↦ Q.Le (apply π ξ) (apply π η)) (aleph1In M.carrier)
          (aleph1In M.carrier)) σ)))
    {𝒟 : ZFSet.{u}} (h𝒟 : 𝒟 ∈ (M.extend _ hG).carrier)
    (h𝒟i : HasInjectionIn (M.extend _ hG).carrier 𝒟 (aleph1In M.carrier))
    (h𝒟d : ∀ D ∈ 𝒟, Q.IsDense D) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ Q.P ∧ Q.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D := by
  let I : FSFrame M.carrier := cccPreorders hLM ho
  have hw : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hww := prod_mem hw hw
  have hwi := hasInjectionIn_of_subset (M := M.carrier) hw fun _ h ↦ h
  have hWκ := hasInjectionIn_prod_of_bounds hw isCardinalIn_aleph1In (omega_subset_alephNatIn 1) hw
    hw hwi hwi
  have hc := cccPreorders_hasCCC hb hLM ho hbf L (ZFSet.mem_insert _ _)
  refine exists_filter (I := I) hb hbf hw (omega_subset_alephNatIn 1) hL hWκ hc
    (A := fun α _ F ↦ ∃ hα : α ∈ L, ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hα) K),
      ∃ Z ∈ (M.extend _ hK).carrier, Ψ (M.extend _ hK).carrier (envCons Z (envCons
        (I.eval F (genericSet (I.before hb hbf hα) K)) σ)))
    (fun F hF α₀ hα₀ h ↦ hhit F hF α₀ hα₀ fun α hα h0 ↦ (h α hα h0).2) hG Q hQ
    (fun π hπ hπf hπ0 hπs ↦ ?_) h𝒟 h𝒟i h𝒟d
  obtain ⟨Z, hZ, hZY, hΨZ⟩ := hwit π hπ hπf hπ0 hπs
  have hsN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨F, hF, α₀, hα₀, h⟩ := I.exists_late_name hb hbf hΨ hσ hw (omega_subset_alephNatIn 1) hL
    hww hWκ hY₁ hY₁κ hww (fun _ h ↦ h) hdown hfull hc hG (pullback_le_mem Q (hsN hw) hπ)
    (fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩) hZ hZY hΨZ
  exact ⟨F, hF, α₀, hα₀, fun α hα h0 ↦ ⟨⟨hα, (h α hα h0).1⟩,
    cccPreorders_good hb hLM ho hbf hα hF fun K hK ↦ by
      obtain ⟨Z, hZM, hZ⟩ := (h α hα h0).1 K hK
      exact hpre _ _ _ hZM hZ, (h α hα h0).2⟩⟩

/-- **Martin's axiom.** If the length is not the supremum of `ℵ₁` smaller ordinals and the book uses
each name at arbitrarily late stages, then the final model satisfies Martin's axiom at `ℵ₁`. -/
theorem cccPreorders_martinAxiomAleph1In {L : ZFSet.{u}} (hLM : L ∈ M.carrier)
    (ho : ZFSet.IsOrdinal L) (hbf : ZFSet.IsFunc L (cccPreorders hLM ho).names book)
    (hL : (cccPreorders hLM ho).Long (aleph1In M.carrier))
    (hhit : ∀ F ∈ (cccPreorders hLM ho).names, ∀ α₀ ∈ L, ∃ α ∈ L, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric ((cccPreorders hLM ho).poset book hb hbf L (ZFSet.mem_insert _ _)) G) :
    MartinAxiomAleph1In (M.extend _ hG).carrier := by
  have hw : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (cccPreorders_hasCCC hb hLM ho hbf L (ZFSet.mem_insert _ _)) hG
  intro Q hQc hQ 𝒟 h𝒟 h𝒟i h𝒟d
  rw [h1] at hQ h𝒟i
  have hσ : ∀ i, envCons (aleph1In M.carrier) (fun _ ↦ ∅) i ∈ M.carrier
    | 0 => hw
    | _ + 1 => empty_mem _
  refine cccPreorders_exists_filter hb hLM ho hbf hL
    (Ψ := fun N ρ ↦ ρ 3 = ∅ → BoundedPreorder N (ρ 2) (ρ 1)) (pureFormula_boundedPreorder 1 2 3) hσ
    (empty_mem _) (hasInjectionIn_of_subset (empty_mem _) (ZFSet.empty_subset _))
    (fun N R Z _ h ↦ h rfl) (fun N N' hN X _ Z _ h _ ↦ ?_) (fun α hα K hK ↦ ⟨∅,
      empty_mem (M.extend _ hK).carrier, fun _ ↦ boundedPreorder_prod (cccPreorders hLM ho).zero⟩)
    (fun F hF α₀ hα₀ _ ↦ hhit F hF α₀ hα₀) hG Q hQ (fun π hπ hπf hπ0 hπs ↦ ⟨∅,
      empty_mem (M.extend _ hG).carrier, ZFSet.empty_subset _, fun _ ↦ ?_⟩) h𝒟 h𝒟i h𝒟d
  · have h' := h rfl
    exact ⟨h'.refl, h'.top, h'.trans, fun A hA ↦ h'.bounded A (hN hA)⟩
  · have h' := boundedPreorder_pullback Q hQc hπ (h1.symm ▸ hπf) hπ0 (h1.symm ▸ hπs)
    rw [h1] at h'
    exact h'

end FSFrame

end TopologyByExample.Forcing
