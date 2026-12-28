/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.OneStep
public import TopologyByExample.Forcing.Model.Sections
public import TopologyByExample.Forcing.PartitionForcing.Different.Poset
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.Sequence.Subtrees
import TopologyByExample.Forcing.Proper.ClubWitness
import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
import TopologyByExample.Forcing.ProperForcingAxiom.Statement
import TopologyByExample.Forcing.Submodels.FiniteCharacter

/-!
# One step of the iteration for wide trees

Let `N` be a countable elementary submodel all of whose members which meet all rows contain hits.
For a wide tree `S` in `N` and a name in `N` for a set of graded finite sets which meets all rows,
consider the graded finite sets `(x, i, z, E)` such that some wide subtree of `S`, with prescribed
splitting, puts at a finite level members into the named set which are at least as good. A union of
finitely many finite sets shows that they meet all rows. So some hit is among them, and a fusion
gives a guarded generic wide tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel PPointLimit SubOstaszewski BoundedQSet PartitionForcing PartitionTight
open PartitionForcing.Different

/-- Bounded formulas applied to variables and constants. -/
private theorem bdef_of_pure {N : ZFSet.{u}} {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R)
    {t : ℕ → (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : ∀ i, BTerm N (t i)) :
    BDef N (fun ρ ↦ R (fun i ↦ t i ρ)) := by
  choose a ha h using ht
  choose j hj using fun i ↦ h i i
  refine ⟨_, a, hR.reindex j, ha, fun ρ ↦ ?_⟩
  rw [show interleave ρ a ∘ j = fun i ↦ t i ρ from funext fun i ↦ hj i ρ a rfl]

section BDef

variable {N k w m : ZFSet.{u}} {U t f : (ℕ → ZFSet.{u}) → ZFSet.{u}}

private theorem bdef_lists (hk : k ∈ N) (hw : w ∈ N) (hU : BTerm N U) (ht : BTerm N t)
    (hf : BTerm N f) : BDef N (fun ρ ↦ Lists (U ρ) k w (t ρ) (f ρ)) :=
  bdef_of_pure (t := fun | 0 => U | 1 => t | 2 => f | 3 => fun _ ↦ k | _ => fun _ ↦ w)
    (pureDelta0_lists 0 3 4 1 2) (by
      rintro (_ | _ | _ | _ | _)
      exacts [hU, ht, hf, .const hk, .const hw])

private theorem bdef_low (hU : BTerm N U) (ht : BTerm N t) :
    BDef N (fun ρ ↦ ∀ i ∈ dom (t ρ), i ∈ U ρ) :=
  bdef_of_pure (t := fun | 0 => t | _ => U) (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2))
    (by rintro (_ | _) <;> assumption)

private theorem bdef_high (hU : BTerm N U) (ht : BTerm N t) :
    BDef N (fun ρ ↦ ∀ i ∈ U ρ, i ∈ dom (t ρ)) :=
  bdef_of_pure (t := fun | 0 => t | _ => U) (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1))
    (by rintro (_ | _) <;> assumption)

end BDef

section Step

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B D S T c x i z E θ N : ZFSet.{u}} {k m : ℕ}

/-- The condition `c` puts a graded set at least as good as the given one into the named set. -/
private def Puts (V : Set ZFSet.{u}) [TransitiveModel V] (B D x i z E c : ZFSet.{u}) : Prop :=
  ∃ y ∈ (widePoset V).P, ZFSet.pair c y ∈ (widePoset V).le ∧ ∃ u ∈ graded V, ZFSet.pair y u ∈ D ∧
    ∃ x' ∈ ZFSet.omega.{u}, ∃ i' ∈ aleph1In V, ∃ z' ∈ ZFSet.omega.{u}, ∃ E' ∈ finSets V,
      IsTup V u x' i' z' E' ∧ x ⊆ x' ∧ E' ⊆ E ∧ Below B i z i' z'

/-- The conditions which put a set at least as good as the given one into the named set. -/
private noncomputable def putSet (V : Set ZFSet.{u}) [TransitiveModel V] (B D x i z E : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (Puts V B D x i z E) (widePoset V).P

/-- The graded sets reached by reductions of the tree `S`. -/
private noncomputable def reached (V : Set ZFSet.{u}) [TransitiveModel V] (B D S m k : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun u ↦ ∃ x ∈ ZFSet.omega.{u}, ∃ i ∈ aleph1In V, ∃ z ∈ ZFSet.omega.{u},
    ∃ E ∈ finSets V, IsTup V u x i z E ∧ ∃ U ∈ (widePoset V).P,
      Red U (putSet V B D x i z E) S m k (finSeqs natSeqs.{u}) ZFSet.omega) (graded V)

private theorem params (hm : Model V θ N) (hP : (widePoset V).P ∈ N) : ZFSet.omega ∈ N ∧
    aleph1In V ∈ N ∧ finSets V ∈ N ∧ graded V ∈ N ∧ finSeqs natSeqs.{u} ∈ N ∧
    ZFSet.prod ZFSet.omega (finSets V) ∈ N ∧
    ZFSet.prod (aleph1In V) (ZFSet.prod ZFSet.omega (finSets V)) ∈ N := by
  have hω := hm.omega_mem hP
  have h1 := hm.aleph1 hP
  have hE : finSets V ∈ N := TreePoset.model_finSubsets_mem hm h1
  have h2 := Model.prod_mem hm hω hE
  have h3 := Model.prod_mem hm h1 h2
  exact ⟨hω, h1, hE, Model.prod_mem hm hω h3,
    elemSubmodel_finSeqs_mem hm.mem hm.regular hm.omega hm.elem.2.2
      (elemSubmodel_finSeqs_mem hm.mem hm.regular hm.omega hm.elem.2.2 hω hω) hω, h2, h3⟩

private theorem reached_mem (hm : Model V θ N) (hP : (widePoset V).P ∈ N)
    (hle : (widePoset V).le ∈ N) (hB : B ∈ N) (hD : D ∈ N) (hS : S ∈ N) {m k : ZFSet.{u}}
    (hmN : m ∈ N) (hkN : k ∈ N) : reached V B D S m k ∈ N := by
  obtain ⟨hω, h1, hE, hI, hF, h2, h3⟩ := params hm hP
  have hne : ∃ a, a ∈ N := ⟨_, hP⟩
  unfold reached Red ConeIn putSet Puts IsTup Below
  simp only [ZFSet.mem_sep, and_assoc, ZFSet.subset_def]
  exact sep_mem_model hm hI (by
    bdef hne [bdef_lists hkN hω (BTerm.var hne _) (BTerm.var hne _) (BTerm.var hne _),
      bdef_low (BTerm.const hmN) (BTerm.var hne _), bdef_high (BTerm.const hmN) (BTerm.var hne _),
      bdef_high (BTerm.var hne _) (BTerm.var hne _)])

private theorem putSet_mem (hm : Model V θ N) (hP : (widePoset V).P ∈ N)
    (hle : (widePoset V).le ∈ N) (hB : B ∈ N) (hD : D ∈ N) (hu : Tup x i z E ∈ N) :
    putSet V B D x i z E ∈ N := by
  obtain ⟨hω, h1, hE, hI, hF, h2, h3⟩ := params hm hP
  have hne : ∃ a, a ∈ N := ⟨_, hP⟩
  obtain ⟨hxN, hu⟩ := hm.unpair hu
  obtain ⟨hiN, hu⟩ := hm.unpair hu
  obtain ⟨hzN, hEN⟩ := hm.unpair hu
  unfold putSet Puts IsTup Below
  simp only [ZFSet.subset_def]
  exact sep_mem_model hm hP (by bdef hne)

/-- The graded sets reached by reductions meet all rows. -/
private theorem reached_meets (hT : T ∈ V) (hB : ∀ i ∈ aleph1In V, ∀ j ∈ i, Ev fun k ↦
      ZFSet.pair i k ∈ B → ZFSet.pair j k ∈ B) (hD : D ∈ V)
    (hDT : Table (graded V) (rows V) (rel V T) (widePoset V) D) (hS : IsWide V S) (hk : 1 ≤ k)
    (hth : ∀ t ∈ S, m ≤ lh t → Splits (2 * k) S t) :
    Meets (graded V) (rows V) (rel V T) (reached V B D S (zfNat m) (zfNat k)) := by
  refine ⟨ZFSet.sep_subset, fun mc hmc ↦ ?_⟩
  obtain ⟨n, hn, c, hc, rfl⟩ := ZFSet.mem_prod.mp hmc
  have hr := rel_mem hT
  have hI := graded_mem (V := V)
  have hP := (widePoset V).P_mem
  have hmcV := trans rows_mem hmc
  let C := ZFSet.sep (fun a ↦ ∃ y ∈ (widePoset V).P, ZFSet.pair a y ∈ (widePoset V).le ∧
    ∃ u ∈ graded V, ZFSet.pair (ZFSet.pair n c) u ∈ rel V T ∧ ZFSet.pair y u ∈ D) (widePoset V).P
  have hl := (widePoset V).le_mem
  have hC : C ∈ V := sep_mem_of_definable (by
    generalize ZFSet.pair n c = q at hmcV
    zfdef) hP
  obtain ⟨U, h, hU⟩ := exists_reduced hC hS hk hth fun R hR hRS l ↦ by
    obtain ⟨u, hu, hrow, s, hs, hsR, hsD⟩ := hDT R (widePoset_mem.mpr hR) _ hmc
    obtain ⟨hsw, -, hsR⟩ := widePoset_le.mp hsR
    obtain ⟨t, ht, hlt, hg⟩ := good_of_mem (D := C) hsw (fun _ h ↦ hRS (hsR h))
      (fun b hb hbs ↦ ZFSet.mem_sep.mpr ⟨widePoset_mem.mpr hb, s, hs,
        widePoset_le.mpr ⟨hb, hsw, hbs⟩, u, hu, hrow, hsD⟩) k l
    exact ⟨t, hsR ht, hlt, hg⟩
  have hF t (ht : t ∈ U ∧ lh t = h) : ∃ u ∈ graded V, ZFSet.pair (ZFSet.pair n c) u ∈ rel V T ∧
      ∃ y ∈ (widePoset V).P, (widePoset V).Le (subtreeAt U t) y ∧ ZFSet.pair y u ∈ D := by
    obtain ⟨-, y, hy, hyc, u, hu, h1, h2⟩ := ZFSet.mem_sep.mp (hU.hit t ht.1 ht.2.ge)
    exact ⟨u, hu, h1, y, hy, hyc, h2⟩
  choose! u huI hur y hyP hyU hyD using hF
  have hfin : {t | t ∈ U ∧ lh t = h}.Finite :=
    (finite_level h).subset fun t ht ↦ ⟨hU.wide.sub ht.1, ht.2⟩
  obtain ⟨i, hi, z, hz, E, hE, hcE, hj⟩ := exists_join (V := V) (T := T) (m := n) (c := c) hB
    (hfin.image u) (by
      rintro _ ⟨t, ht, rfl⟩
      exact ⟨huI t ht, hur t ht⟩)
  have hu := mem_graded.mpr ⟨hn, hi, hz, hE⟩
  refine ⟨Tup n i z E, ZFSet.mem_sep.mpr ⟨hu, n, hn, i, hi, z, hz, E, hE, isTup hi hz hE, U,
    widePoset_mem.mpr hU.wide, (red_iff hS hU.wide).mpr ⟨h, { hU with hit := fun t ht hlt ↦ ?_ }⟩⟩,
    pair_mem_rel.mpr ⟨⟨hn, hc⟩, hu, fun _ h ↦ h, hcE⟩⟩
  obtain ⟨v, hv, hvt, hvl⟩ := exists_cut (hU.wide.seq ht) hlt
  have hvU := hU.wide.down t ht v hv hvt
  have hle : (widePoset V).Le (subtreeAt U t) (subtreeAt U v) := widePoset_le.mpr
    ⟨hU.wide.cone ht, hU.wide.cone hvU, fun x hx ↦ by
      obtain ⟨hx, hc⟩ := mem_subtreeAt.mp hx
      refine mem_subtreeAt.mpr ⟨hx, ?_⟩
      rcases hc with hc | hc
      · exact finSeqs_prefix_linear (hU.wide.seq hx) hv (hU.wide.seq ht) hc hvt
      · exact .inr fun _ h ↦ hc (hvt h)⟩
  obtain ⟨x', hx', i', hi', z', hz', E', hE', he⟩ := exists_tup (huI v ⟨hvU, hvl⟩)
  obtain ⟨g1, g2, g3⟩ := hj x' i' z' E' ⟨v, ⟨hvU, hvl⟩, he⟩
  exact ZFSet.mem_sep.mpr ⟨widePoset_mem.mpr (hU.wide.cone ht), y v, hyP v ⟨hvU, hvl⟩,
    hle.trans (hyU v ⟨hvU, hvl⟩), u v, huI v ⟨hvU, hvl⟩, hyD v ⟨hvU, hvl⟩, x', hx', i', hi', z',
    hz', E', hE', he ▸ isTup hi' hz' hE', g1, g2, g3⟩

end Step

/-- **Forcing with wide trees has guarded generic conditions.** -/
theorem oneStep_wide {M : CTM.{u}} {θ N B T L : ZFSet.{u}} (hT : T ∈ M.carrier)
    (hB : ∀ i ∈ aleph1In M.carrier, ∀ j ∈ i, Ev fun k ↦
      ZFSet.pair i k ∈ B → ZFSet.pair j k ∈ B) (hBN : B ∈ N) :
    OneStep M.carrier (widePoset M.carrier) θ N (graded M.carrier) (rows M.carrier)
      (rel M.carrier T) (hitSet M.carrier T B N (Model.height M.carrier N) L) := by
  intro h hP hle _ hhit p hpN hp
  set Q := widePoset M.carrier with hQ
  have hm := h.model
  have hN := hm.elem.1
  obtain ⟨f, hf, hfs⟩ := hasSurjectionIn_of_hasInjectionIn (prod_mem hN omega_mem) omega_mem
    (ZFSet.pair_mem_prod.mpr ⟨hpN, zfNat_mem_omega 0⟩)
    (isCountableIn_prod hN omega_mem hm.elem.2.1 isCountableIn_omega)
  have huniq {n D D' x x' : ZFSet.{u}} (h : ZFSet.pair n (ZFSet.pair D x) ∈ f)
      (h' : ZFSet.pair n (ZFSet.pair D' x') ∈ f) : D = D' ∧ x = x' :=
    ZFSet.pair_inj.mp ((isFunction_of_isFunc hfs.1).2 _ _ _ h h')
  let H := hitSet M.carrier T B N (Model.height M.carrier N) L
  let R n s := ∀ D ∈ N, ∀ x ∈ ZFSet.omega.{u}, ZFSet.pair n (ZFSet.pair D x) ∈ f →
    Table (graded M.carrier) (rows M.carrier) (rel M.carrier T) Q D →
      ∃ a ∈ N, Q.Le s a ∧ ∃ i ∈ graded M.carrier, ZFSet.pair a i ∈ D ∧ ZFSet.pair x i ∈ H
  have h1 := graded_mem (V := M.carrier)
  have h2 := rows_mem (V := M.carrier)
  have h3 := rel_mem hT
  have h4 : H ∈ M.carrier := h.hits
  have h5 := Q.P_mem
  have hE : ZFSet.pairSep R ZFSet.omega Q.P ∈ M.carrier :=
    pairSep_mem (by unfold R Table; zfdef [definable_le Q]) omega_mem Q.P_mem
  have hEi {n a} : ZFSet.pair n a ∈ ZFSet.pairSep R ZFSet.omega Q.P ↔
      n ∈ ZFSet.omega ∧ a ∈ Q.P ∧ R n a := by
    constructor
    · intro h
      obtain ⟨_, hj, _, hs, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hj, hs, h⟩
    · rintro ⟨hj, hs, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hj, _, hs, rfl, h⟩
  have hnN (n : ℕ) : zfNat.{u} n ∈ N :=
    hm.countable_subset (hm.omega_mem hP) isCountableIn_omega (zfNat_mem_omega n)
  -- a table which is always available
  obtain ⟨Z, hZ, hZT, -⟩ := exists_dense_table h hP hle hP fun r hr ↦ ⟨r, hr, .refl hr⟩
  obtain ⟨q, hq, A, -, hAE, hAN, hA⟩ := exists_model_fusion hm hpN (widePoset_mem.mp hp) hE
    fun n S hSN hS _ l k hk hth ↦ by
      obtain ⟨D, hD, x, hx, hfi⟩ := ZFSet.mem_prod.mp
        (apply_mem_codomain hfs.1 (zfNat_mem_omega n))
      have hfi' : ZFSet.pair (zfNat n) (ZFSet.pair D x) ∈ f := hfi ▸ pair_apply_mem
        (isFunction_of_isFunc hfs.1) ((dom_eq_of_isFunc hfs.1).symm ▸ zfNat_mem_omega n)
      obtain ⟨D₀, hD₀, hT₀, hDD⟩ : ∃ D₀ ∈ N,
          Table (graded M.carrier) (rows M.carrier) (rel M.carrier T) Q D₀ ∧
          (Table (graded M.carrier) (rows M.carrier) (rel M.carrier T) Q D → D₀ = D) := by
        by_cases hDT : Table (graded M.carrier) (rows M.carrier) (rel M.carrier T) Q D
        exacts [⟨D, hD, hDT, fun _ ↦ rfl⟩, ⟨Z, hZ, hZT, fun h ↦ (hDT h).elim⟩]
      obtain ⟨u, hu, hxu⟩ := hhit _ (reached_mem hm hP hle hBN hD₀ hSN (hnN l) (hnN k))
        (reached_meets hT hB (hm.trans hD₀) hT₀ hS hk hth) x hx
      obtain ⟨huI, x₁, hx₁, i₁, hi₁, z₁, hz₁, E₁, hE₁, he, U, hUP, hU⟩ := ZFSet.mem_sep.mp hu
      obtain rfl := he.eq
      have huN := (pair_mem_hitSet.mp hxu).2.2.1
      obtain ⟨U, hUN, h', hU⟩ := exists_reduced_model hm hP
        (putSet_mem hm hP hle hBN hD₀ huN) hSN hS ⟨U, (red_iff hS (widePoset_mem.mp hUP)).mp hU⟩
      refine ⟨U, hUN, h', { hU with hit := fun t ht hl ↦ mem_sectionOf.mpr (hEi.mpr
        ⟨zfNat_mem_omega n, widePoset_mem.mpr (hU.wide.cone ht), fun D' _ x' _ hf' hT' ↦ ?_⟩) }⟩
      obtain ⟨rfl, rfl⟩ := huniq hf' hfi'
      obtain rfl := hDD hT'
      have hcN := cone_mem_model hm hU.wide hUN ht
      obtain ⟨hc, y, hy, hcy, v, hv, hyv, x', hx', i', hi', z', hz', E', hE', hv', g1, g2, g3⟩ :=
        ZFSet.mem_sep.mp (hU.hit t ht hl)
      obtain ⟨hω, h1N, hEN, hIN, -, h2N, h3N⟩ := params hm hP
      have hne : ∃ a, a ∈ N := ⟨_, hP⟩
      obtain ⟨hxN, huN⟩ := hm.unpair huN
      obtain ⟨hiN, huN⟩ := hm.unpair huN
      obtain ⟨hzN, hE₁N⟩ := hm.unpair huN
      obtain ⟨w, hwN, hw⟩ := hm.pick (sep_mem_model hm hD₀ (R := fun w ↦ ∃ y ∈ Q.P,
        ∃ v ∈ graded M.carrier, w = ZFSet.pair y v ∧ ZFSet.pair (subtreeAt U t) y ∈ Q.le ∧
          ∃ x' ∈ ZFSet.omega.{u}, ∃ i' ∈ aleph1In M.carrier, ∃ z' ∈ ZFSet.omega.{u},
            ∃ E' ∈ finSets M.carrier, IsTup M.carrier v x' i' z' E' ∧ x₁ ⊆ x' ∧ E' ⊆ E₁ ∧
              Below B i₁ z₁ i' z') (by
          generalize subtreeAt U t = c at hcN
          unfold IsTup Below
          simp only [ZFSet.subset_def]
          bdef hne)) ⟨_, ZFSet.mem_sep.mpr ⟨hyv, y, hy, v, hv, rfl, hcy, x', hx', i', hi', z', hz',
            E', hE', hv', g1, g2, g3⟩⟩
      obtain ⟨hwD, y, hy, v, hv, rfl, hcy, x', hx', i', hi', z', hz', E', hE', hv', g1, g2, g3⟩ :=
        ZFSet.mem_sep.mp hw
      obtain ⟨hyN, hvN⟩ := hm.unpair hwN
      obtain rfl := hv'.eq
      exact ⟨y, hyN, hcy, _, hv, hwD, hit_slide hxu hvN hv g1 g2 g3⟩
  refine ⟨q, hq, generic_guard h hP hle hq.mem_left fun D hD hDT x hx r hr ↦ ?_⟩
  obtain ⟨n, hn, hnf⟩ := hfs.2 _ (ZFSet.pair_mem_prod.mpr ⟨hD, hx⟩)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨a, ha, v, -, hvr, hva⟩ := (hA n).2 r hr
  obtain ⟨b, hbN, hab, h⟩ := (hEi.mp (hAE ha)).2.2 D hD x hx hnf hDT
  exact ⟨v, hvr, b, hbN, hva.trans hab, h⟩

end TopologyByExample.Forcing.GradedFull
