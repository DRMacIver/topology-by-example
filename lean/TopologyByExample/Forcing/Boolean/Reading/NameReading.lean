/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reading.NiceName
public import TopologyByExample.Forcing.Boolean.Internal
public import TopologyByExample.Forcing.Proper.CountableCover
public import TopologyByExample.Forcing.TreePoset.Poset
public import TopologyByExample.Forcing.FormulaMeta.Tactic
public import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# Reading ccc forcing names via `ForcingPoset.readRelation`

Ground-model reading of subsets and reals using `ForcingPoset.NiceName`.

1. `readCoded` / `exists_nice_subset_code` / `exists_nice_subset_rel`: every
   subset `A ⊆ X` in `M[G]` is coded by a ground function on `X` with
   antichain fibres. Under ccc each fibre is countable.
2. `read_countable_subset`: under `HasCCC M P`, every countable subset of a
   ground set `X` in `M[G]` is covered by a countable `B ∈ ctbl M X`.
3. `exists_nice_real_rel`: under `HasCCC M P`, every `f : ω → ω` in `M[G]`
   is read from a countable ground relation `R ⊆ P.P × (ω × ω)` with
   antichain fibers.
4. `realValue` / `realValue_mem_completion` / `realValue_iSup_countable`:
   Boolean value in `P.completion` of a real-name fiber `R_{n,k}`.

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Boolean.Reading

open TransitiveModel FormulaMeta
open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- Read a subset of `X` from a ground function `a : X → 𝒫(P.P)` against `G`. -/
def readCoded (X a : ZFSet.{u}) (G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ p ∈ G, p ∈ apply a x) X

/-- Membership in `readCoded`. -/
theorem mem_readCoded {X a : ZFSet.{u}} {G : Set ZFSet.{u}} {x : ZFSet.{u}} :
    x ∈ readCoded X a G ↔ x ∈ X ∧ ∃ p ∈ G, p ∈ apply a x :=
  ZFSet.mem_sep

/-- Specialize a 3-ary `Uniform` predicate in its last two arguments. -/
theorem def1_spec3 {Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : TreePoset.Uniform.{u} fun V _ ρ ↦ Q V (ρ 0) (ρ 1) (ρ 2))
    {V : Set ZFSet.{u}} [TransitiveModel V] {b c : ZFSet.{u}} (hb : b ∈ V) (hc : c ∈ V) :
    Definable1 V fun x ↦ Q V x b c :=
  (((uniform_toDefinablePred h V).reindex fun | 0 => 2 | 1 => 0 | _ => 1).spec hb).spec hc

/-- Represent a subset of an old set in one extension by a ground antichain table.
For a name valid across extensions, use `ForcingPoset.Name.exists_nice`. -/
theorem exists_nice_subset (hG : IsGeneric P G) {X A : ZFSet.{u}}
    (hX : X ∈ M.carrier) (hA : A ∈ (M.extend P hG).carrier) (hAX : A ⊆ X) :
    ∃ a : P.NiceName X, a.asName.eval hG = A := by
  obtain ⟨τ, rfl⟩ := (ForcingPoset.Name.mem_extension_iff hG).mp hA
  obtain ⟨a, ha⟩ := τ.exists_nice hX
  exact ⟨a, (ha G hG).trans (ZFSet.inter_eq_right_of_subset hAX)⟩

/-- Every subset `A ⊆ X` in a forcing extension is coded by a ground function
`a : X → antichainsIn M.carrier P` and read directly via `readCoded`. -/
theorem exists_nice_subset_code (hG : IsGeneric P G) {X A : ZFSet.{u}}
    (hX : X ∈ M.carrier) (hA : A ∈ (M.extend P hG).carrier) (hAX : A ⊆ X) :
    ∃ a ∈ funsIn M.carrier X (antichainsIn M.carrier P), A = readCoded X a G := by
  obtain ⟨a, rfl⟩ := exists_nice_subset hG hX hA hAX
  exact ⟨a.table, a.spec, ZFSet.ext fun _ ↦ (a.mem_eval hG).trans mem_readCoded.symm⟩

/-- Under `HasCCC M.carrier P`, every subset `A ⊆ X` in `M[G]` is coded by a
function `a : X → ctbl M.carrier P.P` whose fibers are countable antichains. -/
theorem exists_nice_subset_rel (hc : HasCCC M.carrier P) (hG : IsGeneric P G)
    {X A : ZFSet.{u}} (hX : X ∈ M.carrier) (hA : A ∈ (M.extend P hG).carrier) (hAX : A ⊆ X) :
    ∃ a ∈ funsIn M.carrier X (ctbl M.carrier P.P),
      (∀ x ∈ X, P.IsAntichain (apply a x)) ∧ A = readCoded X a G := by
  obtain ⟨a, ha, rfl⟩ := exists_nice_subset_code hG hX hA hAX
  obtain ⟨ham, haf⟩ := (mem_funsIn hX (antichainsIn_mem P)).mp ha
  refine ⟨a, (mem_funsIn hX (ctbl_mem P.P_mem)).mpr ⟨ham, ⟨fun z hz ↦ ?_, haf.2⟩⟩,
    fun x hx ↦ ((mem_antichainsIn P).mp (apply_mem_codomain haf hx)).2, rfl⟩
  obtain ⟨x, hx, C, hC, rfl⟩ := ZFSet.mem_prod.mp (haf.1 hz)
  obtain ⟨hCm, hCa⟩ := (mem_antichainsIn P).mp hC
  exact ZFSet.pair_mem_prod.mpr ⟨hx, (mem_ctbl P.P_mem).mpr ⟨hCm, hCa.1, hc C hCm hCa⟩⟩

/-- Under `HasCCC M.carrier P`, every countable subset of a ground set `X`
in `M[G]` is covered by a countable ground subset `B ∈ ctbl M.carrier X`. -/
theorem read_countable_subset (hc : HasCCC M.carrier P) (hG : IsGeneric P G)
    {X A : ZFSet.{u}} (hX : X ∈ M.carrier) (hA : A ∈ (M.extend P hG).carrier)
    (hAX : A ⊆ X) (hAc : IsCountableIn (M.extend P hG).carrier A) :
    ∃ B ∈ ctbl M.carrier X, A ⊆ B := by
  obtain ⟨I, hIm, hIc, hAI⟩ :=
    proper_countable_cover M P (isProperIn_of_hasCCC P hc) hG hX hA hAX hAc
  have hB := inter_mem hIm hX
  exact ⟨I ∩ X, (mem_ctbl hX).mpr ⟨hB, fun _ h ↦ (ZFSet.mem_inter.mp h).2,
      isCountableIn_of_subset hB hIm (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hIc⟩,
    fun _ h ↦ ZFSet.mem_inter.mpr ⟨hAI h, hAX h⟩⟩

/-- Under `HasCCC M.carrier P`, every `f : ω → ω` in `M[G]` is read from a
countable ground relation `R ⊆ P.P × (ω × ω)` with antichain fibers. -/
theorem exists_nice_real_rel (hc : HasCCC M.carrier P) (hG : IsGeneric P G)
    {f : ZFSet.{u}} (hf : f ∈ omegaFunsIn (M.extend P hG).carrier) :
    ∃ R ∈ M.carrier, R ⊆ ZFSet.prod P.P (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ∧
      IsCountableIn M.carrier R ∧
      (∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
        P.IsAntichain (ZFSet.sep (fun p ↦ ZFSet.pair p (ZFSet.pair n k) ∈ R) P.P)) ∧
      P.readRelation G (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) R = f := by
  obtain ⟨hfm, hfunc⟩ := mem_omegaFunsIn.mp hf
  have hX : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M.carrier := prod_mem omega_mem omega_mem
  obtain ⟨a, heq⟩ := exists_nice_subset hG hX hfm hfunc.1
  have hcX := isCountableIn_prod (omega_mem (M := M.carrier)) omega_mem
    isCountableIn_omega isCountableIn_omega
  refine ⟨a.relation, a.relation_mem, a.relation_subset, a.countable_relation hc hcX,
    fun n hn k hk ↦ ?_, (a.eval_asName hG).symm.trans heq⟩
  have h := a.antichain (ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩)
  exact ⟨ZFSet.sep_subset, fun p hp q hq ↦
    h.2 p (a.mem_relation.mp (ZFSet.mem_sep.mp hp).2).2
      q (a.mem_relation.mp (ZFSet.mem_sep.mp hq).2).2⟩

/-- Boolean value in `P.completion` of a real-name fiber `R_{n,k}`. -/
def realValue (P : ForcingPoset M.carrier) (R n k : ZFSet.{u}) : P.Values :=
  P.generatedValue (ZFSet.sep (fun p ↦ ZFSet.pair p (ZFSet.pair n k) ∈ R) P.P)

/-- Every `realValue P R n k` belongs to the internal completion `P.completion`. -/
theorem realValue_mem_completion {R n k : ZFSet.{u}}
    (hR : R ∈ M.carrier) (hn : n ∈ M.carrier) (hk : k ∈ M.carrier) :
    realValue P R n k ∈ P.completion :=
  P.generatedValue_mem (sep_mem_of_definable
    (def1_spec3 (Q := fun _ _ p x r ↦ ZFSet.pair p x ∈ r) (by uform_auto) (pair_mem hn hk) hR)
    P.P_mem)

/-- A condition in fiber `R_{n,k}` lies in `realValue P R n k`. -/
theorem mem_realValue_of_mem {R n k p : ZFSet.{u}} (hp : p ∈ P.P)
    (hmem : ZFSet.pair p (ZFSet.pair n k) ∈ R) :
    P.cond p hp ∈ realValue P R n k :=
  (ForcingPoset.mem_openCode hp).mp (ForcingPoset.openCode_generatedValue P _ ▸
    ForcingPoset.mem_hull.mpr ⟨hp, fun q hq hqp ↦
      ⟨p, ZFSet.mem_sep.mpr ⟨hp, hmem⟩, q, hq, P.le_refl q hq, hqp⟩⟩)

/-- For a countable index set `K`, the join of `realValue` over `K` is countable. -/
theorem realValue_iSup_countable {R n : ZFSet.{u}} {K : Set ZFSet.{u}} (hK : K.Countable) :
    ∃ t ⊆ (fun k ↦ realValue P R n k) '' K, t.Countable ∧
      (⨆ k ∈ K, realValue P R n k) = sSup t :=
  ⟨(fun k ↦ realValue P R n k) '' K, Set.Subset.rfl, hK.image _, by simp [sSup_image]⟩

end TopologyByExample.Forcing.Boolean.Reading
