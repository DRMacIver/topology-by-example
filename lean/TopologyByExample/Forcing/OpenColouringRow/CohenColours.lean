/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SmallSplitting.CohenReal
public import TopologyByExample.Forcing.OpenColouringRow.ColourPair
import TopologyByExample.Forcing.IndependentSplitting.Covering
import TopologyByExample.Forcing.Layer015
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Complex
import TopologyByExample.Forcing.QSetIteration.Ground
import all TopologyByExample.Forcing.CoherentTree.Poset
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.SmallSplitting.CohenTree

/-!
# A colouring of pairs given by a Cohen real

Let `e α : α → ω`, for `α < ω₁`, be coherent injections in the ground model and let `C ⊆ ω` be a
Cohen real over it. Divide the pairs `β < α < ω₁` into two classes according to whether
`e(α, β) ∈ C`. The colouring posets of both classes are ccc in the extension by `C`: an uncountable
set of conditions has an uncountable subset in the ground model, two members of which can be made
compatible by an extension of any given condition of the Cohen poset, as the finitely many values
of `e` which matter can be made large. By coherence the classes have countable rows.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.KeptPair

open TransitiveModel CoherentTree CccPrecaliber FilterMiller CohenReal CohenTree

variable {M : Set ZFSet.{u}} [TransitiveModel M] {e : ZFSet.{u} → ZFSet.{u} → ℕ}

/-! ### Two conditions which fit together -/

/-- Whenever `x` and `y` give one colour to two ordinals, one of them gives it to both or the value
of `e` at the pair is at least `L`. -/
private def Fit (M : Set ZFSet.{u}) [TransitiveModel M] (e : ZFSet.{u} → ZFSet.{u} → ℕ) (L : ℕ)
    (x y : ZFSet.{u}) : Prop :=
  ∀ v ∈ aleph1In M, ∀ w ∈ v, ∀ n ∈ (ZFSet.omega : ZFSet.{u}),
    (ZFSet.pair v n ∈ x ∧ ZFSet.pair w n ∈ y) ∨ (ZFSet.pair v n ∈ y ∧ ZFSet.pair w n ∈ x) →
      (ZFSet.pair v n ∈ x ∧ ZFSet.pair w n ∈ x) ∨ (ZFSet.pair v n ∈ y ∧ ZFSet.pair w n ∈ y) ∨
        L ≤ e v w

private theorem exists_fit (hinj : ∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ γ ∈ α, e α β = e α γ → β = γ)
    {X : ZFSet.{u}} (hX : X ∈ M)
    (hXs : X ⊆ b3FinSubsetsIn M (ZFSet.prod (aleph1In M) ZFSet.omega))
    (hXu : ¬ IsCountableIn M X) (L : ℕ) : ∃ x ∈ X, ∃ y ∈ X, x ≠ y ∧ Fit M e L x y := by
  have hO := aleph1In_mem (M := M)
  have ho := isOrdinal_aleph1In (M := M)
  have hP := prod_mem hO (omega_mem (M := M))
  have hm {x : ZFSet.{u}} (hx : x ∈ X) := (mem_b3FinSubsetsIn hP).mp (hXs hx)
  obtain ⟨B, hB, hBX, hBu, r, hr, hΔ⟩ := delta_system_lemma hX hXu fun s hs ↦ (hm hs).2.2
  obtain ⟨Z, hZ, hZB, hZc, hZi⟩ := exists_countable_infinite hB hBu
  have hU : ZFSet.sUnion Z ∈ M := sUnion_mem hZ
  have hUc : IsCountableIn M (ZFSet.sUnion Z) := isCountableIn_sUnion_of_isCountableIn hZ hZc
    fun k hk ↦ isCountableIn_of_isFiniteIn (trans hZ hk) (hm (hBX (hZB hk))).2.2
  obtain ⟨β, hβ, hβU⟩ := exists_countable_bound hU hUc
    (R := fun z γ ↦ ∃ n ∈ (ZFSet.omega : ZFSet.{u}), z = ZFSet.pair γ n) (by tvdef) fun z hz ↦ by
      obtain ⟨x, hx, hz⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨γ, hγ, n, hn, rfl⟩ := ZFSet.mem_prod.mp ((hm (hBX (hZB hx))).2.1 hz)
      exact ⟨γ, hγ, n, hn, rfl⟩
  have hβM := trans hO hβ
  -- a condition whose new places lie above those of the countable set
  obtain ⟨y, hyB, hy⟩ : ∃ y ∈ B, ∀ w ∈ β, ∀ n ∈ (ZFSet.omega : ZFSet.{u}),
      ZFSet.pair w n ∈ y → ZFSet.pair w n ∈ r := by
    by_contra! hno
    refine hBu (isCountableIn_of_injective (R := fun z y ↦ z ∈ y ∧ z ∉ r) hB
      (prod_mem hβM omega_mem) (isCountableIn_prod hβM omega_mem (isCountableIn_of_mem_aleph1In hβ)
        isCountableIn_omega) (by tvdef) (fun y hy ↦ ?_) fun z _ y hy y' hy' h h' ↦ ?_)
    · obtain ⟨w, hw, n, hn, h⟩ := hno y hy
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hw, hn⟩, h⟩
    · by_contra hne
      exact h.2 (hΔ y hy y' hy' hne ▸ ZFSet.mem_inter.mpr ⟨h.1, h'.1⟩)
  have hyf := CohenSymmetry.finite_out (hm (hBX hyB)).2.2
  have hyP := (hm (hBX hyB)).2.1
  -- the finitely many places with a small value
  let S : Set ZFSet.{u} := {a | ∃ v w n, ZFSet.pair v n ∈ y ∧ w ∈ v ∧ e v w < L ∧
    a = ZFSet.pair w n}
  have hS : S.Finite := by
    have h1 (z : ZFSet.{u}) (hz : z ∈ y) :
        {a | ∃ v w n, z = ZFSet.pair v n ∧ w ∈ v ∧ e v w < L ∧ a = ZFSet.pair w n}.Finite := by
      obtain ⟨v, hv, n, -, rfl⟩ := ZFSet.mem_prod.mp (hyP hz)
      refine ((Set.Finite.of_injOn (f := e v) (s := {w | w ∈ v ∧ e v w < L}) (t := Set.Iio L)
        (fun _ h ↦ h.2) (fun _ h _ h' he ↦ hinj v hv _ h.1 _ h'.1 he) (Set.finite_Iio L)).image
          fun w ↦ ZFSet.pair w n).subset ?_
      rintro _ ⟨v', w, n', he, hw, hL, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨w, ⟨hw, hL⟩, rfl⟩
    refine (hyf.biUnion h1).subset ?_
    rintro a ⟨v, w, n, h, h'⟩
    exact Set.mem_biUnion (show ZFSet.pair v n ∈ {x | x ∈ y} from h) ⟨v, w, n, rfl, h'⟩
  let T : Set ZFSet.{u} := {z | z ∈ Z ∧ ∃ a ∈ z, a ∉ r ∧ a ∈ S}
  have hT : T.Finite := by
    have h : ∀ z ∈ T, ∃ a ∈ z, a ∉ r ∧ a ∈ S := fun z hz ↦ hz.2
    choose! g hg using h
    refine Set.Finite.of_injOn (f := g) (t := S) (fun z hz ↦ (hg z hz).2.2)
      (fun z hz z' hz' he ↦ ?_) hS
    by_contra hne
    exact (hg z hz).2.1 (hΔ z (hZB hz.1) z' (hZB hz'.1) hne ▸
      ZFSet.mem_inter.mpr ⟨(hg z hz).1, he ▸ (hg z' hz').1⟩)
  obtain ⟨x, hxZ, hx⟩ := (hZi.sdiff (hT.union (Set.finite_singleton y))).nonempty
  have hxy : x ≠ y := fun h ↦ hx (.inr h)
  have hxT : x ∉ T := fun h ↦ hx (.inl h)
  have hxZ : x ∈ Z := hxZ
  have hrxy : x ∩ y = r := hΔ x (hZB hxZ) y hyB hxy
  have hrx {a : ZFSet.{u}} (h : a ∈ r) : a ∈ x := (ZFSet.mem_inter.mp (hrxy ▸ h)).1
  have hry {a : ZFSet.{u}} (h : a ∈ r) : a ∈ y := (ZFSet.mem_inter.mp (hrxy ▸ h)).2
  refine ⟨x, hBX (hZB hxZ), y, hBX hyB, hxy, fun v hv w hw n hn h ↦ ?_⟩
  rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · obtain ⟨γ, hγ, m, -, he⟩ := hβU _ (ZFSet.mem_sUnion.mpr ⟨x, hxZ, h1⟩)
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
    exact .inl ⟨h1, hrx (hy w ((ho.mem hβ).isTransitive _ hγ hw) n hn h2)⟩
  · by_cases hr' : ZFSet.pair w n ∈ r
    · exact .inr (.inl ⟨h1, hry hr'⟩)
    · refine .inr (.inr (not_lt.mp fun hL ↦ hxT ⟨hxZ, _, h2, hr', v, w, n, h1, hw, hL, rfl⟩))

/-! ### Uncountable sets of the extension -/

/-- An uncountable set of the extension which consists of elements of a set of the ground model has
an uncountable subset in the ground model. -/
theorem exists_ground_subset (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (realPoset M.carrier) G) {Y Z : ZFSet.{u}}
    (hY : Y ∈ (M.extend _ hG).carrier) (hZ : Z ∈ M.carrier) (hYZ : Y ⊆ Z)
    (hYu : ¬ IsCountableIn (M.extend _ hG).carrier Y) :
    ∃ X ∈ M.carrier, X ⊆ Y ∧ ¬ IsCountableIn M.carrier X := by
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := fun _ hx ↦
    subset_genericExtension _ hG.one_mem hx
  obtain ⟨E, hEd, -, hE⟩ := exists_nat_table M hG hY hZ
  have hEN (p : ℕ) : ZFSet.sep (fun x ↦ E x p) Z ∈ M.carrier :=
    sep_mem_of_definable (P := fun x ↦ E x p) (mixed hEd (.var 0) (.const p)) hZ
  obtain ⟨W, hW, hWm⟩ : ∃ W ∈ M.carrier, ∀ x n, ZFSet.pair x (en n) ∈ W ↔ x ∈ Z ∧ E x n := by
    refine ⟨ZFSet.sep (fun z ↦ ∃ x ∈ Z, ∃ n ∈ (ZFSet.omega : ZFSet.{u}),
      z = ZFSet.pair x n ∧ E x (de ℕ n)) (ZFSet.prod Z ZFSet.omega),
      sep_mem_of_definable (by tvdef [hEd]) (prod_mem hZ omega_mem), fun x n ↦ ⟨fun h ↦ ?_,
        fun ⟨h1, h2⟩ ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, en_mem_omega n⟩, x, h1, _,
          en_mem_omega n, rfl, by rwa [de_en]⟩⟩⟩
    obtain ⟨-, x', hx', m, -, h2, h3⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hx', by rwa [de_en] at h3⟩
  have hWN := hsub hW
  have hg := STerm.const (real_nums M hG)
  have hgm {a : (ℕ → ZFSet.{u}) → ℕ} (ha : FilterMiller.Term (M.extend _ hG).carrier a) :
      DefinablePred (M.extend _ hG).carrier (fun ρ ↦ a ρ ∈ nums G) := Term.mem ha hg
  obtain ⟨p, hXN, hXu⟩ := exists_uncountable_piece (Q := fun x p ↦ p ∈ nums G ∧
    ZFSet.pair x (en p) ∈ W) hY hYu (by tvdef [hgm, hen]) fun x hx ↦ by
      have hxZ := hYZ hx
      obtain ⟨p, hp, h⟩ := (hE x hxZ).mp hx
      exact ⟨p, hp, (hWm x p).mpr ⟨hxZ, h⟩⟩
  have hp : p ∈ nums G := by
    by_contra hp
    refine hXu (isCountableIn_of_finite hXN (Set.finite_empty.subset fun x hx ↦ ?_))
    exact hp (ZFSet.mem_sep.mp hx).2.1
  refine ⟨_, hEN p, fun x hx ↦ ?_, fun ⟨f, hf, hc⟩ ↦ hXu (isCountableIn_of_subset hXN
    (hsub (hEN p)) (fun x hx ↦ ?_) ⟨f, hsub hf, hc⟩)⟩
  · obtain ⟨hx, h⟩ := ZFSet.mem_sep.mp hx
    exact (hE x hx).mpr ⟨p, hp, h⟩
  · obtain ⟨-, -, h⟩ := ZFSet.mem_sep.mp hx
    exact ZFSet.mem_sep.mpr ((hWm x p).mp h)

/-! ### The colouring -/

/-- The pairs `(v, x)` with `v ∈ x ∈ ω₁` and `e(x, v) ∈ C`, or `e(x, v) ∉ C`. -/
private noncomputable def colRel (M : Set ZFSet.{u}) [TransitiveModel M]
    (e : ZFSet.{u} → ZFSet.{u} → ℕ) (C : Set ℕ) (i : Bool) : ZFSet.{u} :=
  ZFSet.pairSep (fun v x ↦ v ∈ x ∧ (e x v ∈ C ↔ i = true)) (aleph1In M) (aleph1In M)

private theorem mem_colRel {C : Set ℕ} {i : Bool} {v x : ZFSet.{u}} :
    ZFSet.pair v x ∈ colRel M e C i ↔
      v ∈ aleph1In M ∧ x ∈ aleph1In M ∧ v ∈ x ∧ (e x v ∈ C ↔ i = true) := by
  refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ ?_, fun ⟨h1, h2, h⟩ ↦
    ⟨v, h1, x, h2, rfl, h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨ha, hb, h⟩

private theorem colRel_mem (he : Definable3 M (fun n x y ↦ de ℕ n = e x y)) {C : Set ℕ}
    (hC : Real M C) (i : Bool) : colRel M e C i ∈ M := by
  have hCt := STerm.const hC
  have hm {a : (ℕ → ZFSet.{u}) → ℕ} (ha : FilterMiller.Term M a) :
      DefinablePred M (fun ρ ↦ a ρ ∈ C) := Term.mem ha hCt
  have ht : FilterMiller.Term M (fun ρ ↦ e (ρ 1) (ρ 0)) :=
    natFun₂ (f := e) he (DefTerm.var 1) (DefTerm.var 0)
  have h1 : DefinablePred M (fun ρ ↦ e (ρ 1) (ρ 0) ∈ C) := hm (a := fun ρ ↦ e (ρ 1) (ρ 0)) ht
  have h2 : DefinablePred M (fun ρ ↦ ρ 0 ∈ ρ 1) :=
    DefinablePred.mem nonempty 0 1
  exact pairSep_mem ((h2.and (h1.iff (.prop' (i = true)))).of_iff fun _ _ ↦ Iff.rfl)
    aleph1In_mem aleph1In_mem

private theorem iff_of_differ {a b d : Prop} (h : ¬ (a ↔ d) ↔ ¬ (b ↔ d)) : a ↔ b := by
  by_cases a <;> by_cases b <;> by_cases d <;> simp_all

/-- Coherence gives countable rows. -/
private theorem countableRows_colRel (he : Definable3 M (fun n x y ↦ de ℕ n = e x y)) {C : Set ℕ}
    (hC : Real M C) (i : Bool)
    (hcoh : ∀ α ∈ aleph1In M, ∀ γ ∈ α, {β | β ∈ γ ∧ e α β ≠ e γ β}.Finite) :
    CountableRows (aleph1In M) (colRel M e C i) := by
  intro δ hδ
  have hO := aleph1In_mem (M := M)
  have ho := isOrdinal_aleph1In (M := M)
  have hD := colRel_mem he hC i
  have hδM := trans hO hδ
  have hrow {x : ZFSet.{u}} (hx : x ∈ aleph1In M) {c : ZFSet.{u}} (hc : c ∈ x) :
      Joined (colRel M e C i) x c ↔ (e x c ∈ C ↔ i = true) := by
    refine ⟨fun h ↦ h.elim (fun h ↦ ?_) fun h ↦ (mem_colRel.mp h).2.2.2, fun h ↦
      .inr (mem_colRel.mpr ⟨ho.isTransitive _ hx hc, hx, hc, h⟩)⟩
    exact (ZFSet.mem_asymm hc (mem_colRel.mp h).2.2.1).elim
  -- the finite sets of places at which some row differs from that of `δ`
  let R (F x : ZFSet.{u}) : Prop := ∀ c ∈ δ,
    c ∈ F ↔ ¬ (Joined (colRel M e C i) x c ↔ Joined (colRel M e C i) δ c)
  have hR : Definable2 M R := by
    unfold R Joined
    generalize colRel M e C i = D at *
    tvdef
  let 𝓕 := ZFSet.sep (fun F ↦ ∃ x ∈ aleph1In M, R F x) (b3FinSubsetsIn M δ)
  have hfin : b3FinSubsetsIn M δ ∈ M := b3FinSubsetsIn_mem hδM
  have h𝓕 : 𝓕 ∈ M := sep_mem_of_definable (by tvdef [hR]) hfin
  have h𝓕c : IsCountableIn M 𝓕 := isCountableIn_of_subset h𝓕 hfin ZFSet.sep_subset
    (b3_hasInjectionIn_finSubsetsIn hδM omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      (isCountableIn_of_mem_aleph1In hδ))
  obtain ⟨α, hα, hb⟩ := exists_countable_bound h𝓕 h𝓕c hR fun F hF ↦ (ZFSet.mem_sep.mp hF).2
  have key {x : ZFSet.{u}} (hx : x ∈ aleph1In M) (hδx : δ ⊆ x) (hxf : δ = x ∨ δ ∈ x) :
      ∃ y ∈ α, ∀ c ∈ δ, Joined (colRel M e C i) x c ↔ Joined (colRel M e C i) y c := by
    let F := ZFSet.sep (fun c ↦
      ¬ (Joined (colRel M e C i) x c ↔ Joined (colRel M e C i) δ c)) δ
    have hFf : {c | c ∈ F}.Finite := by
      rcases hxf with rfl | hδx'
      · exact Set.finite_empty.subset fun c hc ↦ (ZFSet.mem_sep.mp hc).2 Iff.rfl
      · refine (hcoh x hx δ hδx').subset fun c hc ↦ ?_
        obtain ⟨hc, h⟩ := ZFSet.mem_sep.mp hc
        refine ⟨hc, fun he ↦ h ?_⟩
        rw [hrow hx (hδx hc), hrow hδ hc, he]
    have hF : F ∈ 𝓕 := ZFSet.mem_sep.mpr ⟨IndependentSplitting.fin_of_subset hδM hFf
      ZFSet.sep_subset, x, hx, fun c hc ↦ by simp [F, ZFSet.mem_sep, hc]⟩
    obtain ⟨y, hy, hFy⟩ := hb F hF
    refine ⟨y, hy, fun c hc ↦ ?_⟩
    have h1 : c ∈ F ↔ ¬ (Joined (colRel M e C i) y c ↔ Joined (colRel M e C i) δ c) := hFy c hc
    have h2 : c ∈ F ↔ ¬ (Joined (colRel M e C i) x c ↔ Joined (colRel M e C i) δ c) := by
      simp [F, ZFSet.mem_sep, hc]
    exact iff_of_differ (h2.symm.trans h1)
  -- a common bound of `δ` and `α`
  obtain ⟨δ', hδ', h1, h2⟩ : ∃ δ' ∈ aleph1In M, δ ⊆ δ' ∧ α ⊆ δ' := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hδ) (ho.mem hα) with h | rfl | h
    exacts [⟨α, hα, (ho.mem hα).isTransitive _ h, fun _ h ↦ h⟩, ⟨_, hδ, fun _ h ↦ h, fun _ h ↦ h⟩,
      ⟨δ, hδ, fun _ h ↦ h, (ho.mem hδ).isTransitive _ h⟩]
  refine ⟨δ', hδ', fun x hx ↦ ?_⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hx) (ho.mem hδ) with h | rfl | h
  · exact ⟨x, h1 h, fun _ _ ↦ Iff.rfl⟩
  · obtain ⟨y, hy, h⟩ := key hx (fun _ h ↦ h) (.inl rfl)
    exact ⟨y, h2 hy, h⟩
  · obtain ⟨y, hy, h⟩ := key hx ((ho.mem hx).isTransitive _ h) (.inr h)
    exact ⟨y, h2 hy, h⟩

/-- The colouring posets are ccc in the extension by the Cohen real. -/
private theorem hasCCC_colRel (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (realPoset M.carrier) G)
    (heM : Definable3 M.carrier (fun n x y ↦ de ℕ n = e x y))
    (hinj : ∀ α ∈ aleph1In M.carrier, ∀ β ∈ α, ∀ γ ∈ α, e α β = e α γ → β = γ) (i : Bool)
    (hD : colRel (M.extend _ hG).carrier e (real G) i ∈ (M.extend _ hG).carrier) :
    HasCCC (M.extend _ hG).carrier (colPoset (M.extend _ hG).carrier _ hD) := by
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := fun _ hx ↦
    subset_genericExtension _ hG.one_mem hx
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ realPoset_hasCCC hG
  have hO := aleph1In_mem (M := M.carrier)
  have hON := aleph1In_mem (M := (M.extend _ hG).carrier)
  have hP := prod_mem hO (omega_mem (M := M.carrier))
  have hF := fin_mem (M := M.carrier)
  intro A hA hanti
  by_contra hu
  have hAm {p : ZFSet.{u}} (hp : p ∈ A) := (mem_colourConditions hON).mp (hanti.1 hp)
  obtain ⟨X, hX, hXA, hXu⟩ := exists_ground_subset M hG hA hF (fun p hp ↦
    IndependentSplitting.fin_of_subset hP (CohenSymmetry.finite_out (hAm hp).2.2.1)
      (h1 ▸ (hAm hp).2.1)) hu
  have hXs : X ⊆ b3FinSubsetsIn M.carrier (ZFSet.prod (aleph1In M.carrier) ZFSet.omega) :=
    fun p hp ↦ IndependentSplitting.fin_of_subset hP
      (CohenSymmetry.finite_out (hAm (hXA hp)).2.2.1) (h1 ▸ (hAm (hXA hp)).2.1)
  have hbits {a b : (ℕ → ZFSet.{u}) → ℕ} (ha : FilterMiller.Term M.carrier a)
      (hb : FilterMiller.Term M.carrier b) :
      DefinablePred M.carrier (fun ρ ↦ a ρ ∈ (↑(bits (b ρ)) : Set ℕ)) := mem_bits ha hb
  obtain ⟨q, hq, -, x, hx, y, hy, hxy, h⟩ := meets_nat hG (Φ := fun q ↦ ∃ x ∈ X, ∃ y ∈ X, x ≠ y ∧
    ∀ v ∈ aleph1In M.carrier, ∀ w ∈ v, ∀ n ∈ (ZFSet.omega : ZFSet.{u}),
      (ZFSet.pair v n ∈ x ∧ ZFSet.pair w n ∈ y) ∨ (ZFSet.pair v n ∈ y ∧ ZFSet.pair w n ∈ x) →
        (ZFSet.pair v n ∈ x ∧ ZFSet.pair w n ∈ x) ∨ (ZFSet.pair v n ∈ y ∧ ZFSet.pair w n ∈ y) ∨
          (e v w < len q ∧ (e v w ∈ (↑(bits q) : Set ℕ) ↔ ¬ i = true)))
      (by tvdef [natFun₂ heM, term_len, hbits]) (zero_mem_nums hG) fun q _ ↦ by
        obtain ⟨x, hx, y, hy, hxy, h⟩ := exists_fit hinj hX hXs hXu (len q)
        have hxf := finite_of_mem_fin hP (hXs hx)
        have hyf := finite_of_mem_fin hP (hXs hy)
        -- the finitely many values
        have hV : {k | ∃ v w n, (ZFSet.pair v n ∈ x ∨ ZFSet.pair v n ∈ y) ∧
            (ZFSet.pair w n ∈ x ∨ ZFSet.pair w n ∈ y) ∧ k = e v w}.Finite := by
          classical
          let f (z : ZFSet.{u}) : ZFSet.{u} :=
            if h : ∃ v n, z = ZFSet.pair v n then h.choose else ∅
          have hf (v n : ZFSet.{u}) : f (ZFSet.pair v n) = v := by
            have hz : ∃ v' n', ZFSet.pair v n = ZFSet.pair v' n' := ⟨_, _, rfl⟩
            have h : f (ZFSet.pair v n) = hz.choose := dite_eq_left hz
            exact h.trans (ZFSet.pair_inj.mp hz.choose_spec.choose_spec).1.symm
          refine (((hxf.union hyf).prod (hxf.union hyf)).image
            fun z : ZFSet.{u} × ZFSet.{u} ↦ e (f z.1) (f z.2)).subset ?_
          rintro _ ⟨v, w, n, h1, h2, rfl⟩
          exact ⟨(ZFSet.pair v n, ZFSet.pair w n), ⟨h1, h2⟩, by simp only [hf]⟩
        obtain ⟨m, hm⟩ := hV.bddAbove
        obtain ⟨s, hs, hsl, hsv⟩ := exists_ext q (m := max (len q) (m + 1)) (le_max_left _ _)
          fun _ ↦ ¬ i = true
        refine ⟨s, hs, x, hx, y, hy, hxy, fun v hv w hw n hn hvw ↦ ?_⟩
        rcases h v hv w hw n hn hvw with h | h | h
        · exact .inl h
        · exact .inr (.inl h)
        · have hlt : e v w < max (len q) (m + 1) := lt_max_of_lt_right (Nat.lt_succ_of_le
            (hm ⟨v, w, n, by tauto, by tauto, rfl⟩))
          exact .inr (.inr ⟨hsl ▸ hlt, by simpa using hsv _ h hlt⟩)
  refine hanti.2 x (hXA hx) y (hXA hy) hxy ?_
  have hxm := hAm (hXA hx)
  have hym := hAm (hXA hy)
  have hcross {v w n : ZFSet.{u}} (hn : n ∈ ZFSet.omega)
      (hD : ZFSet.pair w v ∈ colRel (M.extend _ hG).carrier e (real G) i)
      (hvw : (ZFSet.pair v n ∈ x ∧ ZFSet.pair w n ∈ y) ∨
        (ZFSet.pair v n ∈ y ∧ ZFSet.pair w n ∈ x)) : False := by
    obtain ⟨hw1, hv1, hwv, hc⟩ := mem_colRel.mp hD
    have hO {n} (hn : n ∈ ZFSet.omega) : ZFSet.pair (ZFSet.pair w n) (ZFSet.pair v n) ∈
        colourOrder (aleph1In (M.extend _ hG).carrier)
          (colRel (M.extend _ hG).carrier e (real G) i) :=
      mem_colourOrder.mpr ⟨w, hw1, v, hv1, n, hn, rfl, rfl, hD⟩
    rcases h v (h1 ▸ hv1) w hwv n hn hvw with h | h | ⟨h2, h3⟩
    · exact hxm.2.2.2 _ h.2 _ h.1 (hO hn)
    · exact hym.2.2.2 _ h.2 _ h.1 (hO hn)
    · have h4 := (mem_real hG hq h2).symm.trans h3
      have h5 := hc.symm.trans h4
      tauto
  have hu : x ∪ y ∈ colourConditions (M.extend _ hG).carrier (aleph1In (M.extend _ hG).carrier)
      (colRel (M.extend _ hG).carrier e (real G) i) := by
    refine (mem_colourConditions hON).mpr ⟨union_mem hxm.1 hym.1, fun z hz ↦
      (ZFSet.mem_union.mp hz).elim (hxm.2.1 ·) (hym.2.1 ·),
        isFiniteIn_union hxm.1 hym.1 hxm.2.2.1 hym.2.2.1, fun a ha b hb hab ↦ ?_⟩
    obtain ⟨w, -, v, -, n, hn, rfl, rfl, hD⟩ := mem_colourOrder.mp hab
    rcases ZFSet.mem_union.mp ha with ha | ha <;> rcases ZFSet.mem_union.mp hb with hb | hb
    exacts [hxm.2.2.2 _ ha _ hb hab, hcross hn hD (.inr ⟨hb, ha⟩), hcross hn hD (.inl ⟨hb, ha⟩),
      hym.2.2.2 _ ha _ hb hab]
  exact ⟨x ∪ y, hu, colourPoset_le_iff.mpr ⟨hu, hanti.1 (hXA hx), fun _ h ↦
    ZFSet.mem_union.mpr (.inl h)⟩, colourPoset_le_iff.mpr ⟨hu, hanti.1 (hXA hy), fun _ h ↦
      ZFSet.mem_union.mpr (.inr h)⟩⟩

/-- **A Cohen real gives a colour pair.** -/
theorem exists_isColourPair (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (realPoset M.carrier) G) :
    ∃ D : Bool → ZFSet.{u}, IsColourPair (M.extend _ hG).carrier D := by
  obtain ⟨e, he, hinj, hcoh⟩ := exists_coherent M.carrier
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := fun _ hx ↦
    subset_genericExtension _ hG.one_mem hx
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ realPoset_hasCCC hG
  have hm := colRel_mem (he _ hsub) (real_real M hG)
  refine ⟨colRel (M.extend _ hG).carrier e (real G), hm, fun i x h ↦
    ZFSet.mem_irrefl x (mem_colRel.mp h).2.2.1, fun x hx y hy hne ↦ ?_, fun i ↦
      countableRows_colRel (he _ hsub) (real_real M hG) i (h1 ▸ hcoh), fun i ↦
        hasCCC_colRel M hG (he _ subset_rfl) hinj i (hm i)⟩
  have ho := isOrdinal_aleph1In (M := (M.extend _ hG).carrier)
  have key {x y : ZFSet.{u}} (hx : x ∈ aleph1In (M.extend _ hG).carrier)
      (hy : y ∈ aleph1In (M.extend _ hG).carrier) (h : x ∈ y) :
      ZFSet.pair x y ∈ colRel (M.extend _ hG).carrier e (real G) true ∨
        ZFSet.pair x y ∈ colRel (M.extend _ hG).carrier e (real G) false := by
    by_cases hc : e y x ∈ real G
    · exact .inl (mem_colRel.mpr ⟨hx, hy, h, by simpa using hc⟩)
    · exact .inr (mem_colRel.mpr ⟨hx, hy, h, by simpa using hc⟩)
  rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hx) (ho.mem hy) with h | h | h
  · exact (key hx hy h).imp .inl .inl
  · exact (hne h).elim
  · exact (key hy hx h).imp .inr .inr

/-- There is a model of `GCH` with a colour pair. -/
theorem exists_ctm_isColourPair :
    ∃ (M : CTM.{u}) (D : Bool → ZFSet.{u}), GCHIn M.carrier ∧ IsColourPair M.carrier D := by
  obtain ⟨M, -, hGCH, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (realPoset M.carrier) (realPoset M.carrier).one_mem_P
  obtain ⟨D, hD⟩ := exists_isColourPair M hG
  exact ⟨M.extend _ hG, D, ccc_small_preserves_gchIn M _ realPoset_hasCCC
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1)) hGCH hG, hD⟩

end TopologyByExample.Forcing.KeptPair
