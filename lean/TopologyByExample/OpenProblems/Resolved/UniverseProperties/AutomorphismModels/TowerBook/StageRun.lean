/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.TowerBook.Params
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.KeptTowers
public import TopologyByExample.Forcing.IndependentSplitting.GenericBook

/-!
# Meaning of the formula for the iterands

Let `W` be the stage `α < ω₂` of a finite support iteration.

* `StageRun`: a tower along a filtration of `W` by earlier stages for the function given by the
  guess for `α`, where the function maps the reals of each of these earlier stages to reals of the
  same stage.
* `TowerData.stageRun`, `StageRun.exists_towerData`: the formula for tower data has this meaning.
* `Iterand.boundedPreorder`, `Iterand.harmless_or_run`, `exists_iterand`: at each stage there is an
  iterand given by the formula, and iterands given by the formula satisfy the countable chain
  condition.
* `exists_iterand_formula`: the formula, with one parameter in the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.Book
  Forcing.MillerReflect Forcing.OCAZFC Forcing.PartitionForcing Forcing.FilterMiller
  IndependentSplitting

theorem mem_of_pair_mem {W : Set ZFSet.{u}} [TransitiveModel W] {a b C : ZFSet.{u}} (hC : C ∈ W)
    (h : ZFSet.pair a b ∈ C) : a ∈ W ∧ b ∈ W := by
  have h1 := trans hC h
  have h2 : ({a, b} : ZFSet.{u}) ∈ W := trans h1 (ZFSet.mem_pair.mpr (.inr rfl))
  exact ⟨trans h2 (ZFSet.mem_pair.mpr (.inl rfl)), trans h2 (ZFSet.mem_pair.mpr (.inr rfl))⟩

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {E g R₀ α m C C' F f v : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G) (hα : α ∈ aleph2In M.carrier)

/-- Tables of sets given by names are tables of the subsets of `D` in the stages. -/
theorem tableIn_iff (hm : CofinalSeq M.carrier α m) {D : ZFSet.{u}} (hD : D ∈ M.carrier)
    (hC : C ∈ St hG (B.index_lt hα)) :
    TableIn (St hG (B.index_lt hα)) (aleph1In M.carrier) D (suppSet M.carrier D)
      (gs (G := G) (B.index_lt hα)) m C ↔
        TableOf (St hG (B.index_lt hα)) (fun ε ↦ stage hG (apply m ε)) D C := by
  have hN := ground_subset hG (B.index_lt hα)
  have h2 := aleph2In_mem (M := M.carrier)
  have hsub (ε) (hε : ε ∈ aleph1In M.carrier) : apply m ε ⊆ α :=
    (isOrdinal_aleph2In.mem hα).isTransitive _ (apply_mem_codomain hm.func hε)
  have key (ε) (hε : ε ∈ aleph1In M.carrier) (x : ZFSet.{u}) :
      ((∀ k ∈ x, k ∈ D) ∧ ∃ ν ∈ St hG (B.index_lt hα), ZFSet.pair ε ν ∈ m ∧
        ∃ τ ∈ St hG (B.index_lt hα), ZFSet.pair ν τ ∈ suppSet M.carrier D ∧ ∀ k ∈ D, k ∈ x ↔
          ∃ v ∈ St hG (B.index_lt hα), ZFSet.pair k v ∈ τ ∧
            ∃ t ∈ v, t ∈ gs (G := G) (B.index_lt hα)) ↔
      x ∈ stage hG (apply m ε) ∧ x ⊆ D := by
    have hν := hm.apply_mem hα hε
    have hval {τ : ZFSet.{u}} (hτ : τ ∈ ocaNames M.carrier D) {k : ZFSet.{u}} (hk : k ∈ D) :
        (∃ v ∈ St hG (B.index_lt hα), ZFSet.pair k v ∈ τ ∧
          ∃ t ∈ v, t ∈ gs (G := G) (B.index_lt hα)) ↔
        ∃ t ∈ apply τ k, t ∈ gs (G := G) (B.index_lt hα) := by
      have hf := ((mem_ocaNames hD).mp hτ).2
      constructor
      · rintro ⟨v, -, h1, h3⟩
        rwa [← (pair_mem_iff_apply hf hk).mp h1]
      · exact fun h ↦ ⟨_, hN (apply_mem ((mem_ocaNames hD).mp hτ).1 (trans hD hk)),
          (pair_mem_iff_apply hf hk).mpr rfl, h⟩
    rw [stage_eq hG hν]
    constructor
    · rintro ⟨hxD, ν, -, hεν, τ, -, hτ, hx⟩
      obtain rfl := (pair_mem_iff_apply hm.func hε).mp hεν
      obtain ⟨-, h3, h4⟩ := (mem_suppSet hD).mp hτ
      exact ⟨(mem_st_iff hG (B.index_lt hα) hν (hsub ε hε) hD hxD).mpr
        ⟨τ, h3, h4, fun k hk ↦ (hx k hk).trans (hval h3 hk)⟩, hxD⟩
    · rintro ⟨hx, hxD⟩
      obtain ⟨τ, h3, h4, h5⟩ := (mem_st_iff hG (B.index_lt hα) hν (hsub ε hε) hD hxD).mp hx
      exact ⟨hxD, _, hN (trans h2 hν), (pair_mem_iff_apply hm.func hε).mpr rfl, τ,
        hN ((mem_ocaNames hD).mp h3).1, (mem_suppSet hD).mpr ⟨hν, h3, h4⟩,
          fun k hk ↦ (h5 k hk).trans (hval h3 hk).symm⟩
  have hst (ε) (hε : ε ∈ aleph1In M.carrier) :
      stage hG (apply m ε) ⊆ St hG (B.index_lt hα) := by
    rw [stage_eq hG (hm.apply_mem hα hε)]
    exact st_mono hG _ _ (hsub ε hε)
  unfold TableIn TableOf
  rw [aleph1_st hG (B.index_lt hα)]
  refine forall_congr' fun ε ↦ forall_congr' fun hε ↦ ⟨fun h x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩,
    fun h x _ ↦ (h x).trans (key ε hε x).symm⟩
  · exact (key ε hε x).mp ((h x (mem_of_pair_mem hC hx).2).mp hx)
  · exact (h x (hst ε hε hx.1)).mpr ((key ε hε x).mpr hx)

section Table

variable {W : Set ZFSet.{u}} [TransitiveModel W] {N : ZFSet.{u} → Set ZFSet.{u}}
  [∀ ε, TransitiveModel (N ε)]

omit [∀ ε, TransitiveModel (N ε)] in
theorem cohenIn_iff (hC : TableOf W N ZFSet.omega C) (hs : ∀ ε ∈ aleph1In W, N ε ⊆ W) :
    CohenIn W (aleph1In W) C ↔
      ∀ ε ∈ aleph1In W, ∃ x : Set ℕ, FilterMiller.Real W x ∧ CohenOver (N ε) x := by
  refine forall_congr' fun ε ↦ forall_congr' fun hε ↦ exists_congr fun x ↦ and_congr_right fun _ ↦
    ⟨fun h D hD ↦ h D (hs ε hε hD) ((hC ε hε _).mpr ⟨hD, st_subset D⟩),
      fun h D _ hD ↦ h D ((hC ε hε _).mp hD).1⟩

theorem closed_iff (hC : TableOf W N ZFSet.omega C) (hs : ∀ ε ∈ aleph1In W, N ε ⊆ W)
    (hF : ZFSet.IsFunc (powersetIn W ZFSet.omega) (powersetIn W ZFSet.omega) F) :
    (∀ ε ∈ aleph1In W, ∀ x ∈ W, ∀ y ∈ W, ZFSet.pair ε x ∈ C → ZFSet.pair x y ∈ F →
      ZFSet.pair ε y ∈ C) ↔ ∀ ε ∈ aleph1In W, ∀ X : Set ℕ, FilterMiller.Real (N ε) X →
        FilterMiller.Real (N ε) (ofFun F X) := by
  have hp {x : ZFSet.{u}} : x ∈ powersetIn W ZFSet.omega ↔ x ∈ W ∧ x ⊆ ZFSet.omega :=
    mem_powersetIn omega_mem
  constructor
  · intro h ε hε X hX
    have h1 := hp.mpr ⟨hs ε hε hX, st_subset X⟩
    have h2 := hp.mp (apply_mem_codomain hF h1)
    have h3 := h ε hε _ (hs ε hε hX) _ h2.1 ((hC ε hε _).mpr ⟨hX, st_subset X⟩)
      ((pair_mem_iff_apply hF h1).mpr rfl)
    exact real_rd ((hC ε hε _).mp h3).1
  · intro h ε hε x hx y _ h1 h2
    obtain ⟨h3, h4⟩ := (hC ε hε _).mp h1
    have h5 := hp.mpr ⟨hx, h4⟩
    obtain rfl := (pair_mem_iff_apply hF h5).mp h2
    have h6 := (hp.mp (apply_mem_codomain hF h5)).2
    have h7 := h ε hε (rd ℕ x) (real_rd h3)
    rw [ofFun, st_rd_of_subset h4, FilterMiller.Real, st_rd_of_subset h6] at h7
    exact (hC ε hε _).mpr ⟨h7, h6⟩

end Table

/-- A tower at the stage `α` along the earlier stages given by `m`, for the function `F` given by
the guess for `α`. -/
structure StageRun (E g m F f v : ZFSet.{u}) : Prop where
  /-- The numbers of the earlier stages are a cofinal sequence. -/
  seq : CofinalSeq M.carrier α m
  /-- The stage has uncountable cofinality. -/
  bounded : CountablyBounded M.carrier α
  /-- The earlier stages are a filtration. -/
  fil : Filtration (St hG (B.index_lt hα)) (fun ε ↦ stage hG (apply m ε))
  /-- The function is given by the guess. -/
  guess : F = decode (St hG (B.index_lt hα)) E (gs (G := G) (B.index_lt hα)) α (apply g α)
  /-- The function is defined on the subsets of `ω`. -/
  func : ZFSet.IsFunc (powersetIn (St hG (B.index_lt hα)) ZFSet.omega)
    (powersetIn (St hG (B.index_lt hα)) ZFSet.omega) F
  /-- The earlier stages are closed under the function. -/
  closed : ∀ ε ∈ aleph1In M.carrier, ∀ X : Set ℕ, FilterMiller.Real (stage hG (apply m ε)) X →
    FilterMiller.Real (stage hG (apply m ε)) (ofFun F X)
  /-- There is a run which gives the tower. -/
  run : ∃ T, CodedRun (St hG (B.index_lt hα)) (fun ε ↦ stage hG (apply m ε)) F (apply f) T (rowOf v)

section Meaning

variable {A : ZFSet.{u}} (hE : RealNames M.carrier E) (hg : g ∈ M.carrier)
  (hgf : ZFSet.IsFunc (aleph2In M.carrier) A g)

include hE hg hgf

/-- **Data for towers give towers.** -/
theorem TowerData.stageRun (hC : C ∈ St hG (B.index_lt hα)) (hC' : C' ∈ St hG (B.index_lt hα))
    (hF : F ∈ St hG (B.index_lt hα)) (hf : f ∈ St hG (B.index_lt hα))
    (hv : v ∈ St hG (B.index_lt hα))
    (h : TowerData (St hG (B.index_lt hα)) (params M.carrier E g R₀) (gs (G := G) (B.index_lt hα))
      α m C C' F f v) : StageRun hG hα E g m F f v := by
  have hN := ground_subset hG (B.index_lt hα)
  have he := aleph1_st hG (B.index_lt hα)
  obtain ⟨hm, hb⟩ := (mem_seqSet hα).mp h.seq
  have h1 := (tableIn_iff hG hα hm omega_mem hC).mp h.table
  have h2 := (tableIn_iff hG hα hm (prod_mem aleph1In_mem omega_mem) hC').mp h.table'
  have hs : ∀ ε ∈ aleph1In (St hG (B.index_lt hα)),
      stage hG (apply m ε) ⊆ St hG (B.index_lt hα) := fun ε hε ↦ by
    rw [he] at hε
    rw [stage_eq hG (hm.apply_mem hα hε)]
    exact st_mono hG _ _ ((isOrdinal_aleph2In.mem hα).isTransitive _
      (apply_mem_codomain hm.func hε))
  have h3 := h.cohen
  have h4 := h.closed
  have h5 := h.run
  change CohenIn _ (aleph1In M.carrier) C at h3
  change ∀ ε ∈ aleph1In M.carrier, _ at h4
  change RunData _ (aleph1In M.carrier) C C' F f v at h5
  rw [← he] at h2 h3 h4 h5
  have hfil := filtration_stage hG hα hm fun ε hε ↦ (cohenIn_iff h1 hs).mp h3 ε (he.symm ▸ hε)
  obtain ⟨h6, h7⟩ := (guessIn_iff hE hN (gs_mem hG _) hα hg hgf hF).mp h.guess
  exact ⟨hm, hb, hfil, h6, h7, fun ε hε ↦ (closed_iff h1 hs h7).mp h4 ε (he.symm ▸ hε),
    h5.exists_codedRun hfil h7 h1 h2 hf hv⟩

/-- **Towers give data.** -/
theorem exists_towerData {ε : ZFSet.{u} → ZFSet.{u}} {T : ZFSet.{u} → Set (ℕ × ℕ × ℕ)}
    {U : ZFSet.{u} → Set (ℕ × ℕ)} (hm : CofinalSeq M.carrier α m)
    (hb : CountablyBounded M.carrier α)
    (hfil : Filtration (St hG (B.index_lt hα)) (fun ε ↦ stage hG (apply m ε)))
    (hF : F = decode (St hG (B.index_lt hα)) E (gs (G := G) (B.index_lt hα)) α (apply g α))
    (hFf : ZFSet.IsFunc (powersetIn (St hG (B.index_lt hα)) ZFSet.omega)
      (powersetIn (St hG (B.index_lt hα)) ZFSet.omega) F)
    (hcl : ∀ ε ∈ aleph1In M.carrier, ∀ X : Set ℕ, FilterMiller.Real (stage hG (apply m ε)) X →
      FilterMiller.Real (stage hG (apply m ε)) (ofFun F X))
    (hR : CodedRun (St hG (B.index_lt hα)) (fun ε ↦ stage hG (apply m ε)) F ε T U) :
    ∃ m ∈ St hG (B.index_lt hα), ∃ C ∈ St hG (B.index_lt hα), ∃ C' ∈ St hG (B.index_lt hα),
      ∃ F ∈ St hG (B.index_lt hα), ∃ f ∈ St hG (B.index_lt hα), ∃ v ∈ St hG (B.index_lt hα),
        TowerData (St hG (B.index_lt hα)) (params M.carrier E g R₀)
          (gs (G := G) (B.index_lt hα)) α m C C' F f v := by
  have hN := ground_subset hG (B.index_lt hα)
  have he := aleph1_st hG (B.index_lt hα)
  obtain ⟨C, hC, h1⟩ := hfil.tableReal
  obtain ⟨C', hC', h2⟩ := hfil.tableProd
  have hFm : F ∈ St hG (B.index_lt hα) := hF ▸ hE.decode_mem hN (gs_mem hG _) hα
    (hN (apply_mem hg (trans aleph2In_mem hα)))
  obtain ⟨f, hf, v, hv, h3⟩ := hR.exists_runData hfil hFf h1 h2
  have h4 := (cohenIn_iff h1 hfil.sub).mpr hfil.cohen
  have h5 := (closed_iff h1 hfil.sub hFf).mpr fun ε hε ↦ hcl ε (he ▸ hε)
  have h6 := (tableIn_iff hG hα hm omega_mem hC).mpr h1
  rw [he] at h2 h3 h4 h5
  have h7 := (tableIn_iff hG hα hm (prod_mem aleph1In_mem omega_mem) hC').mpr
    fun ε hε ↦ h2 ε (he ▸ hε)
  exact ⟨m, hN hm.mem, C, hC, C', hC', F, hFm, f, hf, v, hv, (mem_seqSet hα).mpr ⟨hm, hb⟩, h6, h7,
    h4, (guessIn_iff hE hN (gs_mem hG _) hα hg hgf hFm).mpr ⟨hF, hFf⟩, h5, h3⟩

variable (hR₀ : R₀ ∈ M.carrier) {e : ZFSet.{u}}
  (hRc : CohenRel M.carrier (aleph1In M.carrier) R₀ e)
  (hRt : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ R₀)

/-- An iterand given by the formula is the poset of a tower or Cohen forcing. -/
theorem Iterand.cases {R : ZFSet.{u}} (h : Iterand (St hG (B.index_lt hα))
    (params M.carrier E g R₀) R (gs (G := G) (B.index_lt hα)) α) :
    (∃ m F f v π, StageRun hG hα E g m F f v ∧ π ∈ St hG (B.index_lt hα) ∧
      RelData (aleph1In M.carrier) R v π) ∨ R = R₀ := by
  rcases h with ⟨m, -, C, hC, C', hC', F, hF, f, hf, v, hv, h, π, hπ, h'⟩ | ⟨-, h⟩
  exacts [.inl ⟨m, F, f, v, π, h.stageRun hG hα hE hg hgf hC hC' hF hf hv, hπ, h'⟩, .inr h]

include hR₀ hRc hRt

/-- **Chain condition.** -/
theorem Iterand.boundedPreorder {R : ZFSet.{u}} (h : Iterand (St hG (B.index_lt hα))
    (params M.carrier E g R₀) R (gs (G := G) (B.index_lt hα)) α) :
    BoundedPreorder (St hG (B.index_lt hα)) (aleph1In M.carrier) R := by
  have hN := ground_subset hG (B.index_lt hα)
  have he := aleph1_st hG (B.index_lt hα)
  rcases h.cases hG hα hE hg hgf with ⟨m, F, f, v, π, h1, hπ, h2⟩ | rfl
  · obtain ⟨T, hT⟩ := h1.run
    rw [← he] at h2 ⊢
    exact h2.bounded hπ h1.fil hT
  · have hc := hRc.mono hN
    rw [← he] at hc hRt ⊢
    exact hc.linked.bounded hc.refl hRt hc.trans_rel

omit hR₀ hRc hRt hE hg hgf in
/-- **Existence of iterands.** -/
theorem exists_iterand (hR₀ : R₀ ∈ M.carrier)
    (hRs : R₀ ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    ∃ R ∈ St hG (B.index_lt hα), R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
      Iterand (St hG (B.index_lt hα)) (params M.carrier E g R₀) R
        (gs (G := G) (B.index_lt hα)) α := by
  have he := aleph1_st hG (B.index_lt hα)
  by_cases h : ∃ m ∈ St hG (B.index_lt hα), ∃ C ∈ St hG (B.index_lt hα),
      ∃ C' ∈ St hG (B.index_lt hα), ∃ F ∈ St hG (B.index_lt hα), ∃ f ∈ St hG (B.index_lt hα),
        ∃ v ∈ St hG (B.index_lt hα), TowerData (St hG (B.index_lt hα)) (params M.carrier E g R₀)
          (gs (G := G) (B.index_lt hα)) α m C C' F f v
  · obtain ⟨m, hm, C, hC, C', hC', F, hF, f, hf, v, hv, h⟩ := h
    obtain ⟨R, hR, π, hπ, h1, h2⟩ := exists_relData hv
    rw [he] at h1 h2
    exact ⟨R, hR, h1, .inl ⟨m, hm, C, hC, C', hC', F, hF, f, hf, v, hv, h, π, hπ, h2⟩⟩
  · exact ⟨R₀, ground_subset hG _ hR₀, hRs, .inr ⟨h, rfl⟩⟩

end Meaning

/-- **The formula for the iterands.** -/
theorem exists_iterand_formula {M : Set ZFSet.{u}} [TransitiveModel M] {P : Params.{u}}
    (hP : P.In M) : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧ ∃ c ∈ M,
      ∀ (N : Set ZFSet.{u}) [TransitiveModel N], M ⊆ N → ∀ R ∈ N, ∀ s ∈ N, ∀ O ∈ N, ∀ α ∈ N,
        (Φ N (stageEnv R s O (ZFSet.pair α c)) ↔ Iterand N P R s α) := by
  obtain ⟨Ψ, hΨ, c, hc, h⟩ := (Unif.iterand_def hP 0 1 2).exists_pure
  refine ⟨_, (((PureDelta0.isPair 1 0 5).toPureFormula.and
    (hΨ.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | _ => 1))).ex).ex, c, hc,
      fun N _ hN R hR s hs O hO α hα ↦ ?_⟩
  have h1 : (fun n ↦ envCons c (envCons α (stageEnv R s O (ZFSet.pair α c)))
      ((fun | 0 => 0 | 1 => 2 | 2 => 3 | _ => 1 : ℕ → ℕ) n)) =
        envCons c (envCons R (envCons s fun _ ↦ α)) := by
    funext n
    rcases n with _ | _ | _ | n <;> rfl
  have h2 := h N hN (envCons R (envCons s fun _ ↦ α)) (by
    rintro (_ | _ | n)
    exacts [hR, hs, hα])
  constructor
  · rintro ⟨α', -, c', -, h3, h4⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
    exact h2.mp ((congrArg (Ψ N) h1).mp h4)
  · exact fun h3 ↦ ⟨α, hα, c, hN hc, rfl, (congrArg (Ψ N) h1).mpr (h2.mpr h3)⟩

end TopologyByExample.TrivialAutomorphisms
