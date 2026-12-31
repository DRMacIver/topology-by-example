/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.Copies
public import TopologyByExample.Forcing.PartitionForcing.Width
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Copies of a member in an elementary submodel

A wide family of pairs of a triple over a stem and a finite subset of a tree without uncountable
chains has any finite number of members with a common point and pairwise incomparable finite sets.
We conclude that members of a family outside a countable elementary submodel of height `δ` have
copies in the submodel: if `(o, ρ)` belongs to a family in the submodel, `ρ` is disjoint from the
submodel, and `o` passes through `(δ, t)`, then for each `k` the submodel contains `k` members
`(o j, ρ j)` of the family such that all `o j` approximate `(δ, t)` and the `ρ j` are pairwise
incomparable. If `k` is larger than the number of elements of `ρ`, then one of the `ρ j` is
incomparable with `ρ`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel Runs SubOstaszewski Approximation PPointLimit TreePoset

local notation "Seqs" => finSeqs ZFSet.omega

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S T R F θ K a b d e f h o t v x ρ : ZFSet.{u}}
  {m n k : ℕ} {w z : ℕ → ℕ}

theorem rights_of_stem (hO : ZFSet.pair d (ZFSet.pair f a) ∈ objects V S b)
    (h : Stem V S b v d f) : Tr (rights V S b) (ZFSet.pair d (ZFSet.pair f a)) b v :=
  (tr_rights hO).mpr ((tr_rights (mem_of_rights h).1).mp h)

/-- Triples have fewer points than those which they fit below. -/
theorem FitsBox.of_lefts (h : FitsBox V S b d f a o)
    (hL : Tr (CompactLSpaces.lefts V S b) (ZFSet.pair d (ZFSet.pair f a)) x t) :
    Tr (CompactLSpaces.lefts V S b) o x t := by
  have hO := (mem_of_lefts hL).1
  obtain ⟨m, r, rfl⟩ := exists_tup (mem_objects.mp hO).2.1
  obtain ⟨m', z, rfl⟩ := exists_tup (mem_of_lefts hL).2.2
  obtain rfl := (length_eq hO).1 hL
  obtain ⟨hx, hdx, hz⟩ := (tr_lefts_tup hO).mp hL
  exact h.lefts hx (.inl hdx) hz

/-- The pair `x` consists of a point which fits below `e` and a member of `F` linked with `e`, and
of the finite set of this member. -/
private def Below (V : Set ZFSet.{u}) [TransitiveModel V] (S T R b v F e x : ZFSet.{u}) : Prop :=
  ∃ d ∈ aleph1In V, ∃ f ∈ Seqs, ∃ a ∈ finSets V, ∃ ρ ∈ powersetIn V T, ∃ o ∈ objects V S b,
    ∃ ρ' ∈ powersetIn V T, x = ZFSet.pair (ZFSet.pair d (ZFSet.pair f a)) ρ ∧ Stem V S b v d f ∧
      e = ZFSet.pair o ρ' ∧ FitsBox V S b d f a o ∧ Free R ρ' ρ ∧ ∃ o' ∈ objects V S b, ∃ y ∈ F,
        y = ZFSet.pair o' ρ ∧ FitsBox V S b d f a o'

/-- The parameter `i` is `(F, (β, (t, N)))`, and `e` is a member of `F` which passes through
`(β, t)` and whose finite set has less than `N` elements. -/
private def Passes (V : Set ZFSet.{u}) [TransitiveModel V] (S T b i e : ZFSet.{u}) : Prop :=
  ∃ F β t N, i = ZFSet.pair F (ZFSet.pair β (ZFSet.pair t N)) ∧ e ∈ F ∧ ∃ o ∈ objects V S b,
    ∃ ρ ∈ powersetIn V T, e = ZFSet.pair o ρ ∧ Tr (rights V S b) o β t ∧ ¬ HasInjectionIn V N ρ

/-- The parameter `c` is `(F, g)`, and `g` fits below the triple of the member `e` of `F`. -/
private def FitsFst (V : Set ZFSet.{u}) [TransitiveModel V] (S T b e c : ZFSet.{u}) : Prop :=
  ∃ F ∈ powersetIn V (ZFSet.prod (objects V S b) (powersetIn V T)), ∃ d ∈ aleph1In V, ∃ f ∈ Seqs,
    ∃ a ∈ finSets V, c = ZFSet.pair F (ZFSet.pair d (ZFSet.pair f a)) ∧ e ∈ F ∧
      ∃ o ∈ objects V S b, ∃ ρ ∈ powersetIn V T, e = ZFSet.pair o ρ ∧ FitsBox V S b d f a o

/-- Cardinalities of finite sets in the model. -/
private theorem encard_le_iff (hρ : ρ ∈ V) (hf : {x | x ∈ ρ}.Finite) :
    ¬ HasInjectionIn V (zfNat (n + 1)) ρ ↔ {x | x ∈ ρ}.encard ≤ n := by
  have h : {x | x ∈ ρ} = (CccPrecaliber.fset ρ : Set ZFSet.{u}) :=
    Set.ext fun x ↦ (CccPrecaliber.mem_fset hf).symm
  rw [CccPrecaliber.hasInjectionIn_zfNat_iff hρ hf, h, Set.encard_coe_eq_coe_finsetCard,
    Nat.cast_le]
  omega

namespace IsCopySystem

private theorem below_mem (hD : IsCopySystem V S T R) (hb : b ∈ aleph1In V) (hv : v ∈ V)
    (hF : F ∈ V) (he : e ∈ V) : ZFSet.sep (Below V S T R b v F e)
      (ZFSet.prod (objects V S b) (powersetIn V T)) ∈ V := by
  have hA := hD.approx hb
  have hL := definable_tr hA.left_mem
  have hR := definable_tr hA.right_mem
  have hO := hA.obj_mem
  have hP := powersetIn_mem hD.tree.mem
  have hRV := hD.tree.rel_mem
  have hW := aleph1In_mem (M := V)
  have hs := natSeqs_mem (V := V)
  have hfs := finSets_mem (N := V)
  have h0 := empty_mem V
  have hbV := TransitiveModel.trans hW hb
  exact sep_mem_of_definable (by unfold Below Stem FitsBox Free; zfdef [hL, hR]) (prod_mem hO hP)

/-- **Common points.** A wide family over a stem has any finite number of members with a common
point and pairwise incomparable finite sets. -/
theorem exists_common (hD : IsCopySystem V S T R) (hb : b ∈ aleph1In V) (k : ℕ) :
    ∀ {F}, IsFamily V S T b (tup m w) F n → WideFam V F → ∃ (H : ZFSet.{u}) (z : ℕ → ℕ),
      Stem V S b (tup m w) H (tup m z) ∧
        (∃ o ρ, ZFSet.pair o ρ ∈ F ∧ Tr (lefts V S b) o H (tup m z)) ∧
          ∃ o ρ : Fin k → ZFSet.{u}, (∀ j, ZFSet.pair (o j) (ρ j) ∈ F ∧
            Tr (lefts V S b) (o j) H (tup m z)) ∧ ∀ i j, i ≠ j → Free R (ρ i) (ρ j) := by
  have ho := isOrdinal_aleph1In (M := V)
  have hvV := TransitiveModel.trans (natSeqs_mem (V := V)) (tup_mem m w)
  induction k with
  | zero =>
    intro F hF hw
    obtain ⟨d, q, ρ, hc, -⟩ := hw ∅ (empty_mem V) isCountableIn_empty
    have hcO := (ZFSet.pair_mem_prod.mp (hF.sub hc)).1
    obtain ⟨d', m', r, a, hform, hd, ha, hbd, had, hap⟩ := exists_form hcO
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hform
    have hcR := hF.stem _ _ hc
    obtain rfl := (length_eq hcO).2 hcR
    obtain ⟨-, -, hrw⟩ := (tr_rights_tup hcO).mp hcR
    obtain ⟨h, hh, hdh, -⟩ := exists_above (empty_mem V) isCountableIn_empty hd
    obtain ⟨z, hz⟩ := hD.nodes.exists_lift hh (.inl hdh) r
    exact ⟨h, z, (stem_tup.mpr ⟨hb, hd, hbd, hap, hrw⟩).lift hh (.inl hdh) hz,
      ⟨_, _, hc, (tr_lefts_tup hcO).mpr ⟨hh, hdh, fun i _ x hx ↦
        hz i x ((mem_finSets.mp ha).1 hx) (had x hx)⟩⟩,
      fun j ↦ j.elim0, fun j ↦ j.elim0, fun j ↦ j.elim0, fun j ↦ j.elim0⟩
  | succ k ih =>
    intro F hF hw
    obtain ⟨e, he, hwe⟩ := hD.exists_linked hb hF hw
    have hF' := hD.below_mem hb hvV hF.mem (TransitiveModel.trans hF.mem he)
    have hfam : IsFamily V S T b (tup m w) (ZFSet.sep (Below V S T R b (tup m w) F e)
        (ZFSet.prod (objects V S b) (powersetIn V T))) n := by
      refine ⟨hF', ZFSet.sep_subset, fun o ρ h ↦ ?_, fun o ρ h ↦ ?_⟩
      all_goals
        obtain ⟨hO, d, -, f, -, a, -, ρ₁, -, o₁, -, ρ₂, -, hx, hst, -, -, -, o₂, -, _, hy, rfl,
          -⟩ := ZFSet.mem_sep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hx
      · exact rights_of_stem (ZFSet.pair_mem_prod.mp hO).1 hst
      · exact hF.card _ _ hy
    obtain ⟨H, z, hst, ⟨o₀, ρ₀, h₀, hL₀⟩, o, ρ, hoρ, hfree⟩ := ih hfam fun Q hQ hQc ↦ by
      obtain ⟨d, q, ρ, hc, -, hρQ⟩ := hwe Q hQ hQc
      obtain ⟨hcF, o₁, ho₁, ρ₁, hρ₁, rfl, o₂, ho₂, ρ₂, hρ₂, hc₂, ⟨h, hh, t, -, hst, h1, h2⟩,
        hfr⟩ := ZFSet.mem_sep.mp hc
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hc₂
      obtain ⟨z, rfl⟩ := hst.exists_tup
      obtain ⟨H, hH, hhH, hHQ⟩ := exists_above hQ hQc hh
      obtain ⟨z', hz'⟩ := hD.nodes.exists_lift hH (.inl hhH) z
      have hst' := hst.lift hH (.inl hhH) hz'
      -- both triples have a finite set below the point
      have key {o} (hL : Tr (lefts V S b) o h (tup m z)) : ∃ d' ∈ aleph1In V, ∃ f' ∈ Seqs,
          ∃ a' ∈ finSets V, o = ZFSet.pair d' (ZFSet.pair f' a') ∧ ∀ x ∈ a', x ∈ H := by
        have hO := (mem_of_lefts hL).1
        obtain ⟨d', m', r, a', rfl, hd', ha', -, had, -⟩ := exists_form hO
        have hdh := ((tr_lefts hO).mp hL).2.2.1
        have hdH := (ho.mem hH).isTransitive.mem_trans hdh hhH
        refine ⟨d', hd', _, tup_mem _ _, a', ha', rfl, fun x hx ↦ ?_⟩
        rcases had x hx with h' | rfl
        exacts [(ho.mem hH).isTransitive.mem_trans h' hdH, hdH]
      obtain ⟨d₁, hd₁, f₁, hf₁, a₁, ha₁, he₁, haH₁⟩ := key h1
      obtain ⟨d₂, hd₂, f₂, hf₂, a₂, ha₂, he₂, haH₂⟩ := key h2
      have ha := union_mem_finSets ha₁ ha₂
      obtain ⟨-, -, hbH, hap, -⟩ := stem_tup.mp hst'
      refine ⟨H, ZFSet.pair (tup m z') (a₁ ∪ a₂), ρ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨mem_objects.mpr ⟨hH, tup_mem _ _, ha, hbH, fun x hx ↦ .inl
          ((ZFSet.mem_union.mp hx).elim (haH₁ x) (haH₂ x)), hap⟩, hρ₂⟩, H, hH, _, tup_mem m z', _,
            ha, ρ, hρ₂, o₁, ho₁, ρ₁, hρ₁, rfl, hst', rfl, ?_, hfr, _, ho₂, _, hcF, rfl, ?_⟩,
              hHQ, hρQ⟩
      · exact ⟨lefts_lift h1 hH (.inl hhH) hz', d₁, hd₁, f₁, hf₁, a₁, ha₁, he₁, fun x hx ↦
          ZFSet.mem_union.mpr (.inl hx)⟩
      · exact ⟨lefts_lift h2 hH (.inl hhH) hz', d₂, hd₂, f₂, hf₂, a₂, ha₂, he₂, fun x hx ↦
          ZFSet.mem_union.mpr (.inr hx)⟩
    obtain ⟨-, d, -, f, -, a, -, ρ₁, -, o₁, -, ρ₂, -, hx, -, rfl, hfit, -⟩ := ZFSet.mem_sep.mp h₀
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hx
    have hL₁ := hfit.of_lefts hL₀
    have key j : ∃ o', ZFSet.pair o' (ρ j) ∈ F ∧ Tr (lefts V S b) o' H (tup m z) ∧
        Free R ρ₂ (ρ j) := by
      obtain ⟨hj, hL⟩ := hoρ j
      obtain ⟨-, d, -, f, -, a, -, ρ', -, o₃, -, ρ₃, -, hx', -, he', -, hfr, o₂, -, _, hy, rfl,
        hfit⟩ := ZFSet.mem_sep.mp hj
      obtain ⟨hod, rfl⟩ := ZFSet.pair_inj.mp hx'
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ⟨o₂, hy, hfit.of_lefts (hod ▸ hL), hfr⟩
    choose o' ho' hL' hfr using key
    refine ⟨H, z, hst, ⟨o₁, ρ₂, he, hL₁⟩, Fin.cons o₁ o', Fin.cons ρ₂ ρ,
      Fin.cases ⟨he, hL₁⟩ fun j ↦ ⟨ho' j, hL' j⟩, fun i j hij ↦ ?_⟩
    revert hij
    refine Fin.cases ?_ (fun i ↦ ?_) i <;> refine Fin.cases ?_ (fun j ↦ ?_) j
    · exact fun h ↦ (h rfl).elim
    · exact fun _ ↦ hfr j
    · exact fun _ ↦ (hfr i).symm
    · exact fun h ↦ hfree i j fun he ↦ h (he ▸ rfl)

section Submodel

variable (hD : IsCopySystem V S T R) (hb : b ∈ aleph1In V)
include hD hb

private theorem definable_passes {X : ZFSet.{u}} (hX : X ∈ V) :
    ∃ P : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V P ∧ ∀ F β t N e, F ∈ powersetIn V X →
      β ∈ aleph1In V → t ∈ Seqs → N ∈ ZFSet.omega →
        (P (ZFSet.pair F (ZFSet.pair β (ZFSet.pair t N))) e ↔
          Passes V S T b (ZFSet.pair F (ZFSet.pair β (ZFSet.pair t N))) e) := by
  have hR := definable_tr (hD.approx hb).right_mem
  have hO := (hD.approx hb).obj_mem
  have hP := powersetIn_mem hD.tree.mem
  have hW := aleph1In_mem (M := V)
  have hs := natSeqs_mem (V := V)
  have hω := omega_mem (M := V)
  have hPX := powersetIn_mem hX
  have hi := definable_hasInjectionIn (V := V)
  refine ⟨fun i e ↦ ∃ F ∈ powersetIn V X, ∃ β ∈ aleph1In V, ∃ t ∈ Seqs, ∃ N ∈ ZFSet.omega.{u},
    i = ZFSet.pair F (ZFSet.pair β (ZFSet.pair t N)) ∧ e ∈ F ∧ ∃ o ∈ objects V S b,
      ∃ ρ ∈ powersetIn V T, e = ZFSet.pair o ρ ∧ Tr (rights V S b) o β t ∧ ¬ HasInjectionIn V N ρ,
    by zfdef [hR, hi], fun F β t N e hF hβ ht hN ↦
      ⟨fun ⟨F', _, β', _, t', _, N', _, h⟩ ↦ ⟨F', β', t', N', h⟩, ?_⟩⟩
  rintro ⟨F', β', t', N', he, h⟩
  obtain ⟨rfl, he₁⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, he₂⟩ := ZFSet.pair_inj.mp he₁
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
  exact ⟨F, hF, β, hβ, t, ht, N, hN, rfl, h⟩

private theorem definable_fitsFst : Definable2 V (FitsFst V S T b) := by
  have hL := definable_tr (hD.approx hb).left_mem
  have hO := (hD.approx hb).obj_mem
  have hP := powersetIn_mem hD.tree.mem
  have hW := aleph1In_mem (M := V)
  have hs := natSeqs_mem (V := V)
  have hfs := finSets_mem (N := V)
  have hX := powersetIn_mem (prod_mem hO hP)
  unfold FitsFst FitsBox
  generalize powersetIn V (ZFSet.prod (objects V S b) (powersetIn V T)) = X at hX
  zfdef [hL]

/-- **A triple below several members.** Let `β` be an ordinal in a suitable submodel, and let a
member `(o, ρ)` of a family `F` in the submodel pass through `(β, t)`, where `ρ` is disjoint from
the submodel. Then some triple passes through `(β, t)` and fits below `k` members of `F` with
pairwise incomparable finite sets. -/
private theorem exists_triple_code : ∃ B ∈ V, ∀ θ K, Model V θ K → B ∈ K → Seqs ∈ K → ∀ F ∈ K,
    F ⊆ ZFSet.prod (objects V S b) (powersetIn V T) →
      (∀ o ρ, ZFSet.pair o ρ ∈ F → {x | x ∈ ρ}.Finite) → ∀ o ρ, ZFSet.pair o ρ ∈ F →
        (∀ x ∈ ρ, x ∉ K) → ∀ β ∈ K, (b ∈ β ∨ b = β) → ∀ t, Tr (rights V S b) o β t →
          (∀ d q, o = ZFSet.pair d q → d ∉ K) → ∀ k : ℕ, ∃ g ∈ objects V S b,
            Tr (rights V S b) g β t ∧ ∃ e : Fin k → ZFSet.{u},
              Chosen F (fun _ ↦ FitsFst V S T b) (FreeSnd V S T R b) (ZFSet.pair F g) e := by
  have hoω := isOrdinal_aleph1In (M := V)
  have hO := (hD.approx hb).obj_mem
  have hP := powersetIn_mem hD.tree.mem
  have hXV := prod_mem hO hP
  obtain ⟨P, hPd, hPiff⟩ := hD.definable_passes hb hXV
  obtain ⟨B, hB, hwc⟩ := hD.exists_wide_code hXV (fun _ h ↦ h) (prod_mem (powersetIn_mem hXV)
    (prod_mem aleph1In_mem (prod_mem natSeqs_mem omega_mem))) hPd
  refine ⟨B, hB, fun θ K hK hBK hSK F hFK hFX hfin o ρ hc hρK β hβK hbβ t hR hdK k ↦ ?_⟩
  have hFV := hK.trans hFK
  have hFP := (mem_powersetIn hXV).mpr ⟨hFV, hFX⟩
  obtain ⟨hoO, hβ, ht⟩ := mem_of_rights hR
  have hρP := (ZFSet.pair_mem_prod.mp (hFX hc)).2
  have hρV := ((mem_powersetIn hD.tree.mem).mp hρP).1
  obtain ⟨n, hn⟩ : ∃ n : ℕ, {x | x ∈ ρ}.encard ≤ n :=
    ⟨_, (hfin _ _ hc).encard_eq_coe_toFinset_card.le⟩
  have hNω := zfNat_mem_omega.{u} (n + 1)
  have hcount {A x : ZFSet.{u}} (hA : A ∈ K) (h : IsCountableIn V A) (hx : x ∈ A) : x ∈ K :=
    hK.countable_subset hA h hx
  have hωK := hK.omega_mem hβK
  have htK : t ∈ K := hcount hSK isCountableIn_finSeqs_omega ht
  -- the section of the members which pass through the pair is wide
  let i := ZFSet.pair F (ZFSet.pair β (ZFSet.pair t (zfNat (n + 1))))
  have hiff e : P i e ↔ Passes V S T b i e := hPiff F β t _ e hFP hβ ht hNω
  obtain ⟨d, m, r, a, rfl, hd, ha, hbd, had, hap⟩ := exists_form hoO
  have hw := hwc θ K hK hBK i (hK.pair hFK (hK.pair hβK (hK.pair htK
    (hcount hωK isCountableIn_omega hNω)))) (ZFSet.pair_mem_prod.mpr ⟨hFP,
      ZFSet.pair_mem_prod.mpr ⟨hβ, ZFSet.pair_mem_prod.mpr ⟨ht, hNω⟩⟩⟩) _ _ _ (hFX hc)
    ((hiff _).mpr ⟨F, β, t, _, rfl, hc, _, hoO, ρ, hρP, rfl, hR,
      (encard_le_iff hρV (hfin _ _ hc)).mpr hn⟩) (hdK _ _ rfl) hρK
  have hmem {o ρ} (h : ZFSet.pair o ρ ∈ ZFSet.sep (P i)
      (ZFSet.prod (objects V S b) (powersetIn V T))) : ZFSet.pair o ρ ∈ F ∧
        Tr (rights V S b) o β t ∧ {x | x ∈ ρ}.encard ≤ n := by
    obtain ⟨-, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨F', β', t', N', he, hF', o', -, ρ', hρ', ho', hR', hN'⟩ := (hiff _).mp h
    obtain ⟨rfl, he₁⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, he₂⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ho'
    exact ⟨hF', hR', (encard_le_iff ((mem_powersetIn hD.tree.mem).mp hρ').1
      (hfin _ _ hF')).mp hN'⟩
  obtain ⟨m', y, rfl⟩ := exists_tup ht
  obtain rfl := (length_eq hoO).2 hR
  have hiV : i ∈ V := pair_mem hFV (pair_mem (hK.trans hβK) (pair_mem (hK.trans htK)
    (TransitiveModel.trans omega_mem hNω)))
  have hfam : IsFamily V S T β (tup m y) (ZFSet.sep (P i)
      (ZFSet.prod (objects V S b) (powersetIn V T))) n := by
    refine ⟨sep_mem_of_definable (by zfdef [hPd]) hXV, fun x hx ↦ ?_, fun o ρ h ↦
      (objects_of_rights (hmem h).2.1 hb hbβ).2, fun o ρ h ↦ (hmem h).2.2⟩
    obtain ⟨o, -, ρ, hρ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hx).1
    exact ZFSet.pair_mem_prod.mpr ⟨(objects_of_rights (hmem hx).2.1 hb hbβ).1, hρ⟩
  obtain ⟨H, z, hst, -, o', ρ', ho', hfr⟩ := hD.exists_common hβ k hfam hw
  obtain ⟨-, hH, hβH, -, hzy⟩ := stem_tup.mp hst
  -- the triple at the common point
  have key j : ∃ a' ∈ finSets V, (∀ x ∈ a', x ∈ H) ∧ ∃ d' ∈ aleph1In V, ∃ f' ∈ Seqs,
      o' j = ZFSet.pair d' (ZFSet.pair f' a') := by
    have hO := (mem_of_lefts (ho' j).2).1
    obtain ⟨d', m', r', a', hoj, hd', ha', -, had', -⟩ := exists_form hO
    refine ⟨a', ha', fun x hx ↦ ?_, d', hd', _, tup_mem _ _, hoj⟩
    have hdH := ((tr_lefts (hoj ▸ hO)).mp (hoj ▸ (ho' j).2)).2.2.1
    rcases had' x hx with h' | rfl
    exacts [(hoω.mem hH).isTransitive.mem_trans h' hdH, hdH]
  choose A hAf hAH hAo using key
  obtain ⟨Â, hÂ, hÂA⟩ := exists_union A hAf
  have hble {x} (hx : x ∈ b ∨ x = b) : x ∈ β ∨ x = β := by
    rcases hbβ with h | rfl
    · rcases hx with hx | rfl
      exacts [.inl ((hoω.mem hβ).isTransitive.mem_trans hx h), .inl h]
    · exact hx
  obtain ⟨-, -, hry⟩ := (tr_rights_tup hoO).mp hR
  have hbH : b ∈ H ∨ b = H := by
    rcases hβH with h | rfl
    · rcases hble (.inr rfl) with h' | rfl
      exacts [.inl ((hoω.mem hH).isTransitive.mem_trans h' h), .inl h]
    · exact hbβ
  have hg : ZFSet.pair H (ZFSet.pair (tup m z) Â) ∈ objects V S b := by
    refine mem_objects.mpr ⟨hH, tup_mem _ _, hÂ, hbH, fun x hx ↦ ?_, hap.of_agree
      fun i hi x hx hxb ↦ (hzy i hi x hx (hble hxb)).trans (hry i hi x hx (hble hxb)).symm⟩
    obtain ⟨j, hj⟩ := (hÂA x).mp hx
    exact .inl (hAH j x hj)
  refine ⟨_, hg, (tr_rights_tup hg).mpr ⟨hβ, hβH, hzy⟩, fun j ↦ ZFSet.pair (o' j) (ρ' j),
    fun j ↦ ⟨(hmem (ho' j).1).1, F, hFP, H, hH, _, tup_mem m z, Â, hÂ, rfl, (hmem (ho' j).1).1, ?_⟩,
      fun i j hij o₁ _ ρ₁ _ o₂ _ ρ₂ _ he₁ he₂ ↦ ?_⟩
  · obtain ⟨hOj, hρj⟩ := ZFSet.pair_mem_prod.mp (hFX (hmem (ho' j).1).1)
    obtain ⟨d', hd', f', hf', hoj⟩ := hAo j
    exact ⟨_, hOj, _, hρj, rfl, (tr_lefts_congr hOj (mem_of_lefts (ho' j).2).1).mpr (ho' j).2, d',
      hd', f', hf', A j, hAf j, hoj, fun x hx ↦ (hÂA x).mpr ⟨j, hx⟩⟩
  · obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he₂
    exact hfr i j hij

/-- **Copies in a submodel.** For each `b` there are finitely many sets such that the following
holds for each countable elementary submodel `K` containing them, of height `δ`. Let `F` be a family
in `K` of pairs of a triple over `b` and a finite subset of the tree. Let `(o, ρ)` be a member of
`F` such that `ρ` is disjoint from `K` and `o` passes through `(δ, t)`. Then for each `k` there are
`k` members of `F` in `K` whose triples approximate `(δ, t)` and whose finite sets are pairwise
free for `R`. If `ρ` has at most `n` elements and `n * q < k`, then one of these sets is free
from `ρ` for the relation `R₀` whose predecessors are bounded by `q`. -/
theorem exists_copies {R₀ : ZFSet.{u}} {q : ℕ} (h₀ : IsThinRelation V T R₀)
    (hq : BoundsPredecessors T R₀ R q) :
    ∃ l : List ZFSet.{u}, (∀ x ∈ l, x ∈ V) ∧ ∀ θ K, Model V θ K →
    (∀ x ∈ l, x ∈ K) → ∀ F ∈ K, F ⊆ ZFSet.prod (objects V S b) (powersetIn V T) →
      (∀ o ρ, ZFSet.pair o ρ ∈ F → {x | x ∈ ρ}.Finite) → ∀ o ρ, ZFSet.pair o ρ ∈ F →
        (∀ x ∈ ρ, x ∉ K) → ∀ t, Tr (rights V S b) o (Model.height V K) t → ∀ k : ℕ,
          ∃ o' ρ' : Fin k → ZFSet.{u}, (∀ j, ZFSet.pair (o' j) (ρ' j) ∈ F ∧
            ZFSet.pair (o' j) (ρ' j) ∈ K ∧ Tr (lefts V S b) (o' j) (Model.height V K) t) ∧
              (∀ i j, i ≠ j → Free R (ρ' i) (ρ' j)) ∧
                (∀ n : ℕ, {x | x ∈ ρ}.encard ≤ n → n * q < k → ∃ j, Free R₀ (ρ' j) ρ) := by
  have hoω := isOrdinal_aleph1In (M := V)
  have hA := hD.approx hb
  have hXV := prod_mem hA.obj_mem (powersetIn_mem hD.tree.mem)
  have hPX := powersetIn_mem hXV
  have hbV := TransitiveModel.trans aleph1In_mem hb
  obtain ⟨B₁, hB₁, htriple⟩ := hD.exists_triple_code hb
  obtain ⟨E, hE, hmE, B₂, hB₂, hch⟩ := exists_choices_code hXV (prod_mem hPX hA.obj_mem)
    (hD.definable_fitsFst hb) (hD.definable_freeSnd hb hD.tree.rel_mem)
  obtain ⟨B₃, hB₃, hsec⟩ := code_sections (V := V) (domains := [ZFSet.omega, powersetIn V
      (ZFSet.prod (objects V S b) (powersetIn V T))]) hA.obj_mem (by simp [omega_mem, hPX])
    (R := fun ν ↦ ZFSet.pair (ν 1) (ZFSet.pair (ν 2) (ν 0)) ∈ E) (by zfdef)
  refine ⟨[b, T, R₀, B₁, B₂, B₃, Seqs, objects V S b, listing V S b, lefts V S b, rights V S b], by
    simp [hbV, hD.tree.mem, h₀.rel_mem, hB₁, hB₂, hB₃, hA.label_mem, hA.obj_mem, hA.list_mem,
      hA.left_mem, hA.right_mem], fun θ K hK hl F hFK hFX hfin o ρ hc hρK t hR k ↦ ?_⟩
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
  obtain ⟨hbK, hTK, hRK, hB₁K, hB₂K, hB₃K, h1, h2, h3, h4, h5⟩ := hl
  have hFP := (mem_powersetIn hXV).mpr ⟨hK.trans hFK, hFX⟩
  have hkK : zfNat.{u} k ∈ K :=
    hK.countable_subset (hK.omega_mem hbK) isCountableIn_omega (zfNat_mem_omega k)
  -- the triples below `k` members of the family
  have hG := hsec θ K hK hB₃K [zfNat k, F] (.cons ⟨hkK, zfNat_mem_omega k⟩
    (.cons ⟨hFK, hFP⟩ .nil))
  have hmG {g} : g ∈ ZFSet.sep (fun g ↦ ZFSet.pair (zfNat k) (ZFSet.pair F g) ∈ E)
      (objects V S b) ↔ g ∈ objects V S b ∧ ZFSet.pair (zfNat k) (ZFSet.pair F g) ∈ E :=
    ZFSet.mem_sep
  replace hG : ZFSet.sep (fun g ↦ ZFSet.pair (zfNat k) (ZFSet.pair F g) ∈ E)
    (objects V S b) ∈ K := hG
  generalize ZFSet.sep (fun g ↦ ZFSet.pair (zfNat k) (ZFSet.pair F g) ∈ E)
    (objects V S b) = G at hG hmG
  have hGO : G ⊆ objects V S b := fun g hg ↦ (hmG.mp hg).1
  -- a good ordinal in the submodel which is not smaller than `b`
  obtain ⟨β, hβδ, hbβ, hgood⟩ : ∃ β ∈ Model.height V K, (b ∈ β ∨ b = β) ∧
      IsGood Seqs (lefts V S b) (rights V S b) G β := by
    obtain ⟨β, hβδ, hg⟩ := exists_good_mem hK h1 h4 h5 hG (hD.tight b hb G (hK.trans hG) hGO)
    have hβ := (ZFSet.mem_inter.mp hβδ).2
    rcases (hoω.mem hb).mem_trichotomous (hoω.mem hβ) with h | h | h
    exacts [⟨β, hβδ, .inl h, hg⟩, ⟨β, hβδ, .inr h, hg⟩,
      ⟨b, mem_height hbK hb, .inr rfl, hA.isGood_mono hGO hb h hg⟩]
  obtain ⟨hβK, hβ⟩ := ZFSet.mem_inter.mp hβδ
  have hδ := hK.height_mem
  have hδt := (hoω.mem hδ).isTransitive
  -- restriction of the pair to this ordinal
  obtain ⟨hoO, -, ht⟩ := mem_of_rights hR
  obtain ⟨m, y, rfl⟩ := exists_tup ht
  obtain ⟨y', hy'⟩ := hD.nodes.exists_drop hδ (.inl hβδ) y
  obtain ⟨d, m', r, a, rfl, hd, -⟩ := exists_form hoO
  obtain rfl := (length_eq hoO).2 hR
  obtain ⟨-, hδd, hry⟩ := (tr_rights_tup hoO).mp hR
  have hdK : d ∉ K := fun h ↦ by
    have h' := mem_height h hd
    rcases hδd with h'' | rfl
    exacts [ZFSet.mem_asymm h' h'', ZFSet.mem_irrefl _ h']
  have hβd : β ∈ d := by
    rcases hδd with h | rfl
    exacts [(hoω.mem hd).isTransitive.mem_trans hβδ h, hβδ]
  have hR' : Tr (rights V S b) (ZFSet.pair d (ZFSet.pair (tup m' r) a)) β (tup m' y') := by
    refine (tr_rights_tup hoO).mpr ⟨hβ, .inl hβd, fun i hi x hx hxβ ↦ (hry i hi x hx
      (.inl ?_)).trans (hy' i x hx hxβ)⟩
    rcases hxβ with h | rfl
    exacts [hδt.mem_trans h hβδ, hβδ]
  obtain ⟨g, hgO, hgR, e, he⟩ := htriple θ K hK hB₁K h1 F hFK hFX hfin _ ρ hc hρK β hβK hbβ _ hR'
    (fun d' q he ↦ (ZFSet.pair_inj.mp he).1 ▸ hdK) k
  have hgG : g ∈ G := hmG.mpr ⟨hgO, (hmE k _).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hFP, hgO⟩, e,
    fun j ↦ ⟨hFX (he.1 j).1, (he.1 j).2⟩, he.2⟩⟩
  -- a triple in the submodel and the members of the family above it
  obtain ⟨g', hg', hgL⟩ := hgood _ (tup_mem m' y') ⟨g, hgG, hgR⟩
  obtain ⟨hgO', hgE⟩ := hmG.mp hg'
  have hgK := hA.mem_model hK h2 h3 hgO' hβ (fun x hx ↦ hδt.mem_trans hx hβδ) (tup_mem _ _) hgL
  have hgL' := lefts_lift hgL hδ (.inl hβδ) hy'
  obtain ⟨c, ⟨hc₁, hc₂⟩, hcK⟩ := hch θ K hK hB₂K k _ (hK.pair hFK hgK) hgE
  have key j : ∃ o' ρ', c j = ZFSet.pair o' ρ' ∧ o' ∈ objects V S b ∧ ρ' ∈ powersetIn V T ∧
      c j ∈ F ∧ Tr (lefts V S b) o' (Model.height V K) (tup m' y) := by
    obtain ⟨-, F', -, d', -, f', -, a', -, he, hcF, o', ho', ρ', hρ', hco, hfit⟩ := hc₁ j
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨o', ρ', hco, ho', hρ', hcF, hfit.of_lefts hgL'⟩
  choose o' ρ' hco ho' hρ' hcF hoL using key
  have hfr i j (hij : i ≠ j) : Free R (ρ' i) (ρ' j) :=
    hc₂ i j hij _ (ho' i) _ (hρ' i) _ (ho' j) _ (hρ' j) (hco i) (hco j)
  refine ⟨o', ρ', fun j ↦ ⟨hco j ▸ hcF j, hco j ▸ hcK j, hoL j⟩, hfr, fun n hn hlt ↦ ?_⟩
  have hρT := ((mem_powersetIn hD.tree.mem).mp (ZFSet.pair_mem_prod.mp (hFX hc)).2).2
  have hnk : n * q + 1 ≤ k := hlt
  obtain ⟨j, hj⟩ := hq.exists_free_of_card hρT hn (fun j ↦ ρ' (Fin.castLE hnk j))
    (fun j ↦ ((mem_powersetIn hD.tree.mem).mp (hρ' _)).2) (fun i j hij ↦ hfr _ _ fun h ↦
      hij (Fin.castLE_injective hnk h)) fun j x hx y hy hyx ↦ hρK y hy (mem_of_below h₀ hK hTK hRK
        (hρ' _) (hK.unpair (hco _ ▸ hcK _)).2 (hfin _ _ (hco _ ▸ hcF _)) hx (hρT hy) hyx)
  exact ⟨_, hj⟩

end Submodel

end IsCopySystem

/-- For a tree we need just one more copy than there are elements in the outside set. -/
theorem IsCopyData.exists_copies (hD : IsCopyData V S T R) (hb : b ∈ aleph1In V) :
    ∃ l : List ZFSet.{u}, (∀ x ∈ l, x ∈ V) ∧ ∀ θ K, Model V θ K →
    (∀ x ∈ l, x ∈ K) → ∀ F ∈ K, F ⊆ ZFSet.prod (objects V S b) (powersetIn V T) →
      (∀ o ρ, ZFSet.pair o ρ ∈ F → {x | x ∈ ρ}.Finite) → ∀ o ρ, ZFSet.pair o ρ ∈ F →
        (∀ x ∈ ρ, x ∉ K) → ∀ t, Tr (rights V S b) o (Model.height V K) t → ∀ k : ℕ,
          ∃ o' ρ' : Fin k → ZFSet.{u}, (∀ j, ZFSet.pair (o' j) (ρ' j) ∈ F ∧
            ZFSet.pair (o' j) (ρ' j) ∈ K ∧ Tr (lefts V S b) (o' j) (Model.height V K) t) ∧
              (∀ i j, i ≠ j → Free R (ρ' i) (ρ' j)) ∧
                ({x | x ∈ ρ}.encard < k → ∃ j, Free R (ρ' j) ρ) := by
  obtain ⟨l, hl, hcop⟩ := hD.system.exists_copies hb hD.tree.thinRelation hD.tree.boundsPredecessors
  refine ⟨l, hl, fun θ K hK hkl F hF hs hf o ρ h ho t ht k ↦ ?_⟩
  obtain ⟨x, y, h1, h2, h3⟩ := hcop θ K hK hkl F hF hs hf o ρ h ho t ht k
  refine ⟨x, y, h1, h2, fun hlt ↦ ?_⟩
  obtain ⟨n, hn⟩ := ENat.ne_top_iff_exists.mp (hlt.trans_le le_top).ne
  rw [← hn] at hlt
  exact h3 n hn.symm.le (by rw [Nat.mul_one]; exact_mod_cast hlt)

assert_standard_axioms IsCopySystem.exists_copies

end TopologyByExample.Forcing.CompactLSpaces
