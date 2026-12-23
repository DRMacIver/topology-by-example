/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionQSet.System
public import TopologyByExample.Forcing.PartitionTight.OneStep
public import TopologyByExample.Forcing.BoundedQSet.Decide
import TopologyByExample.Forcing.PPoint.LimitReflect
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# One stage of the fusion

A stage consists of a condition, a table, and a family of nodes with states whose tree meets the
line. We pass from one stage to the next, such that all extensions of the new condition which are
defined on a finite set belong to a dense set and have nodes in one more table, and the marks on the
line up to the length of the new node belong to this finite set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionQSet

open TransitiveModel PartitionTight BoundedQSet Encodable PPointLimit PartitionForcing
  ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N C Ω B A e Y P D T l p p' U U' g : ZFSet.{u}}
  {w w' : Node} {G : Set (Node × St)} {F : List ℕ} {ℓ : Line.{u}}

/-- A stage of the fusion below the condition `p` above the node `w`. -/
structure Stage (C Ω P e N : ZFSet.{u}) (ℓ : Line.{u}) (p : ZFSet.{u}) (w : Node) (U g : ZFSet.{u})
    (G : Set (Node × St)) : Prop where
  /-- The condition belongs to the submodel. -/
  mem : p ∈ N
  /-- The set `p` is a condition. -/
  cnd : p ∈ P
  /-- The table belongs to the submodel. -/
  table : U ∈ N
  /-- The sequence of conditions belongs to the submodel. -/
  list : g ∈ N
  /-- The family of nodes with states is arithmetical in the submodel. -/
  family : Ar (reals N) (· ∈ G)
  /-- The table is positive below the condition. -/
  tab : Tab C Ω P U w.length p
  /-- All members of the sequence are conditions. -/
  conds : ∀ a, cond g a ∈ P
  /-- A state extends `p`, has no values on its finite set, and decides its node. -/
  att : ∀ u s, (u, s) ∈ G → w <+: u →
    cond g s.1 ⊆ p ∧ Off e (cond g s.1) s.2 ∧
      Dcd e P U (cond g s.1) s.2 u
  /-- Each requirement can be treated by a further label. -/
  ext : ∀ u s, (u, s) ∈ G → w <+: u → ∀ b ∈ Ω, ∀ m, ∃ x, Good C b m x ∧ ∃ s', (u ++ [x], s') ∈ G
  /-- The nodes above `w` can be shortened. -/
  pre : ∀ u x s, (u ++ [x], s) ∈ G → w <+: u → ∃ s', (u, s') ∈ G
  /-- The tree of the nodes in the family meets the line. -/
  meets : Meets C ℓ {u | ∃ s, (u, s) ∈ G} w

/-- The states of the nodes on the line contain the finite set `F` and all marks on the line. -/
def Marks (C : ZFSet.{u}) (ℓ : Line.{u}) (w : Node) (F : List ℕ) (G : Set (Node × St)) : Prop :=
  ∀ u s, (u, s) ∈ G → w <+: u → On C ℓ w.length u →
    F ⊆ s.2 ∧ ∀ j, w.length ≤ j → j < u.length → ℓ.num j ∈ s.2

/-- The new condition `p'`, the finite set `F`, the node `w'` and the table `U'` treat the dense set
`D`, the table `T` and the row `l`. -/
structure Treat (P A e D T l : ZFSet.{u}) (p' : ZFSet.{u}) (F : List ℕ) (w' : Node)
    (U' : ZFSet.{u}) : Prop where
  /-- The condition has no values on `F`. -/
  off : Off e p' F
  /-- The condition is defined almost everywhere on the row `l`. -/
  alm : Alm A e l p'
  /-- The condition decides that `w'` belongs to the table. -/
  dcd : Dcd e P U' p' F w'
  /-- All conditions in the table belong to `D`. -/
  dense : ∀ s ∈ P, ∀ u, ZFSet.pair s (nd u) ∈ U' → s ∈ D
  /-- The nodes of the new table lie above nodes of `T` with finitely many initial segments. -/
  root : ∃ c, ∀ s ∈ P, ∀ u, ZFSet.pair s (nd u) ∈ U' → ∃ v, Under w'.length v u ∧
    encode (v.take w'.length) ≤ c ∧ ZFSet.pair s (nd v) ∈ T

/-- The line leads from the node `w` to the node `w'`, and `F` is the finite set of the state of the
family `G` at a node which has the length of `w'`. -/
structure Leads (C : ZFSet.{u}) (ℓ : Line.{u}) (w : Node) (G : Set (Node × St)) (w' : Node)
    (F : List ℕ) : Prop where
  /-- The node `w'` extends `w`. -/
  above : w <+: w'
  /-- The node `w'` is longer than `w`. -/
  lt : w.length < w'.length
  /-- The node `w'` lies on the line from the length of `w` on. -/
  on : On C ℓ w.length w'
  /-- The family has a node of this length on the line with the finite set `F`. -/
  state : ∃ v s, (v, s) ∈ G ∧ w <+: v ∧ On C ℓ w.length v ∧ v.length = w'.length ∧ s.2 = F

/-- Restricting a table to an open set of conditions keeps it positive. -/
theorem Tab.restrict {n : ℕ} (h : Tab C Ω P U n p) (hD : ∀ s ∈ D, ∀ s' ∈ P, s' ⊆ s → s' ∈ D) :
    Tab C Ω P (U ∩ ZFSet.prod D ZFSet.omega) n p := by
  have hm {s : ZFSet.{u}} {u : Node} : ZFSet.pair s (nd u) ∈ U ∩ ZFSet.prod D ZFSet.omega ↔
      ZFSet.pair s (nd u) ∈ U ∧ s ∈ D := by
    rw [ZFSet.mem_inter, ZFSet.pair_mem_prod, and_iff_left (nd_mem_omega u)]
  refine ⟨fun s hs hsp s' hs' hss u h1 ↦ ?_, fun s hs u v huv he h1 ↦ ?_,
    fun s hs hsp u hu h1 b hb m ↦ ?_⟩ <;> obtain ⟨h1, h2⟩ := hm.mp h1
  · exact hm.mpr ⟨h.down s hs hsp s' hs' hss u h1, hD s h2 s' hs' hss⟩
  · exact hm.mpr ⟨h.mono s hs u v huv he h1, h2⟩
  · obtain ⟨s', hs', h3, x, hx, h4⟩ := h.ext s hs hsp u hu h1 b hb m
    exact ⟨s', hs', h3, x, hx, hm.mpr ⟨h4, hD s h2 s' hs' h3⟩⟩

/-- The table with a second node belongs to the submodel. -/
theorem both_mem (h : ArithModel V θ N) (hP : Params N P A e) (hU : U ∈ N) (hT : T ∈ N)
    (n c : ℕ) : both P U T n c ∈ N := by
  have hne := h.nonempty
  have h𝒩 := h.arithClosed
  have hω := h.omega
  have hq : nd [n, c] ∈ N := h.nat _
  obtain ⟨J, hJ, hJd⟩ := h.exists_rel (E := fun v u q _ _ ↦ Under (q.getD 0 0) v u ∧
    encode (v.take (q.getD 0 0)) ≤ q.getD 1 0) (ar_root h𝒩)
  have := sep_mem_model h.model hU (R := fun z ↦ ∃ s ∈ P, ∃ u ∈ ZFSet.omega.{u},
    z = ZFSet.pair s u ∧ ∃ v ∈ ZFSet.omega.{u}, J v u (nd [n, c]) u u ∧ ZFSet.pair s v ∈ T) (by
      have h1 := hP.carrier
      bdef hne [hJd _ _ _ _ _ (.var hne 0) (.var hne 1) (.const hq) (.var hne 1) (.var hne 1)])
  convert this using 1
  ext z
  rw [both, ZFSet.mem_inter, ZFSet.mem_sep, shade, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ ?_
  simp only [PartitionTight.exists_node, hJ]
  constructor
  · rintro ⟨h1, s, u, rfl, v, -, h2, h3, h4⟩
    exact ⟨s, (ZFSet.pair_mem_prod.mp h1).1, u, rfl, v, ⟨h2, h3⟩, h4⟩
  · rintro ⟨s, hs, u, rfl, v, ⟨h2, h3⟩, h4⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hs, nd_mem_omega u⟩, s, u, rfl, v, List.nil_prefix, h2, h3, h4⟩

/-- Nodes in a positive table can be found for all extensions of a condition which are defined on
a finite set, with a bound for their codes. These extensions also belong to a dense open set. -/
theorem exists_enter (S : Setting V B A e Y) {n : ℕ} {r : ZFSet.{u}} {u : Node}
    (hU : Tab C Ω (Cnd V B A e Y) U n p) (hr : r ∈ Cnd V B A e Y) (hrp : r ⊆ p) (hf : Off e r F)
    (hd : Dcd e (Cnd V B A e Y) U r F u) (hD : BoundedQSet.Open (Cnd V B A e Y) p D)
    (hT : ∀ s ∈ Cnd V B A e Y, s ⊆ p → ∃ s' ∈ Cnd V B A e Y, s' ⊆ s ∧ ∃ v : Node,
      v.length = u.length ∧ ZFSet.pair s' (nd v) ∈ T)
    (hTd : ∀ s ∈ Cnd V B A e Y, ∀ s' ∈ Cnd V B A e Y, s' ⊆ s → ∀ v : Node,
      ZFSet.pair s (nd v) ∈ T → ZFSet.pair s' (nd v) ∈ T) (hl : l ∈ aleph1In V) :
    ∃ K, ∃ t ∈ Cnd V B A e Y, Reach (Cnd V B A e Y) A e
      (U ∩ ZFSet.prod D ZFSet.omega) T l r F u u.length K t := by
  obtain ⟨K, -, t, ht, h1, h2, h3⟩ := exists_off S (σ := ℕ) (Γ := fun K s ↦
    ZFSet.pair s (nd u) ∈ U ∧ s ∈ D ∧ ∃ v : Node, v.length = u.length ∧ encode v ≤ K ∧
      ZFSet.pair s (nd v) ∈ T) hr hf (fun K s hs hsr hsF ↦ by
      have hsp : s ⊆ p := fun _ h ↦ hrp (hsr h)
      obtain ⟨s₁, hs₁, h1⟩ := hD.dense s hs hsp
      have hs₁P := hD.sub hs₁
      obtain ⟨s₂, hs₂, h2, v, hv, h3⟩ := hT s₁ hs₁P fun _ h ↦ hsp (h1 h)
      exact ⟨max K (encode v), le_max_left _ _, s₂, hs₂, fun _ h ↦ h1 (h2 h),
        hU.down s hs hsp s₂ hs₂ (fun _ h ↦ h1 (h2 h)) u (hd s hs hsr hsF),
        hD.down s₁ hs₁ s₂ hs₂ h2, v, hv, le_max_right _ _, h3⟩)
    (fun K K' s s' ⟨h1, h2, v, h3, h4, h5⟩ hK hs hsr hs' hss ↦
      ⟨hU.down s hs (fun _ h ↦ hrp (hsr h)) s' hs' hss u h1, hD.down s h2 s' hs' hss, v, h3,
        h4.trans hK, hTd s hs s' hs' hss v h5⟩) 0
  obtain ⟨t', ht', h4, h5, h6⟩ := exists_alm S ht h2 hl
  refine ⟨K, t', ht', fun _ h ↦ h1 (h4 h), h5, fun s hs hst hsF ↦ ?_, h6⟩
  obtain ⟨h7, h8, v, h9, h10, h11⟩ := h3 s hs (fun _ h ↦ h4 (hst h)) hsF
  refine ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr ⟨h7, ZFSet.pair_mem_prod.mpr
    ⟨h8, nd_mem_omega u⟩⟩, mem_shade.mpr ⟨hs, v, List.nil_prefix, ⟨h9, fun j a b hj ha _ ↦ ?_⟩,
      ?_, h11⟩⟩
  · have := (List.getElem?_eq_some_iff.mp ha).1
    omega
  · rwa [← h9, List.take_length]

/-- The family of the nodes of a tree of walks with their states. -/
def walkFam (Q : Sys) (dec : St → Node → Prop) (s : St) (v : Node) : Set (Node × St) :=
  {q | q.1 ∈ walk Q dec s v ∧ q.2 = cur s v.length q.1}

/-- Membership in the family of a tree of walks. -/
theorem mem_walkFam {Q : Sys} {dec : St → Node → Prop} {s s' : St} {v u : Node} :
    (u, s') ∈ walkFam Q dec s v ↔ u ∈ walk Q dec s v ∧ s' = cur s v.length u := Iff.rfl

/-- The family of a tree of walks is arithmetical. -/
theorem ar_walkFam {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) {Q : Sys}
    {dec : ℕ → ℕ → St → Node → Prop} (hQ : Q.Arith 𝒩) (hd : ArDec 𝒩 dec) (n c : ℕ) (s : St)
    (v : Node) : Ar 𝒩 (· ∈ walkFam Q (dec n c) s v) := by
  have h1 := ar_walk (α := Node × St) (n := fun _ ↦ n) (c := fun _ ↦ c) (s := fun _ ↦ s)
    (w := fun _ ↦ v) (u := fun q ↦ q.1) h𝒩 hQ hd (.const _) (.const _) (.const _) (.const _) .fst
  have h2 : Primrec fun q : Node × St ↦ cur s v.length q.1 :=
    primrec_cur.comp (f := fun p : (St × ℕ) × Node ↦ cur p.1.1 p.1.2 p.2)
      (g := fun q : Node × St ↦ ((s, v.length), q.1)) (Primrec.pair (.const _) .fst)
  exact h1.and h𝒩 (.eq h𝒩 .snd h2)

/-- **The next stage.** -/
theorem Stage.next (S : Setting V B A e Y) (h : ArithModel V θ N)
    (hP : Params N (Cnd V B A e Y) A e) (hB : B ∈ N) (hℓ : IsLine V C Ω B N ℓ)
    (hF : Fast C Ω ℓ (reals N)) (hs : Stage C Ω (Cnd V B A e Y) e N ℓ p w U g G)
    (hDN : D ∈ N) (hD : BoundedQSet.Open (Cnd V B A e Y) (rndBinSeqs.{u}) D) (hTN : T ∈ N)
    (hT : PosTable C Ω (Cnd V B A e Y) (codeLe V (aleph1In V) B A e Y) T rndBinSeqs [])
    (hT0 : ∀ s ∈ Cnd V B A e Y, ∃ s' ∈ Cnd V B A e Y, s' ⊆ s ∧ ZFSet.pair s' (nd []) ∈ T)
    (hlN : l ∈ N) (hl : l ∈ aleph1In V) :
    ∃ p' w' U' g' G' F', Stage C Ω (Cnd V B A e Y) e N ℓ p' w' U' g' G' ∧ Marks C ℓ w' F' G' ∧
      p' ⊆ p ∧ U' ⊆ U ∧ Treat (Cnd V B A e Y) A e D T l p' F' w' U' ∧ Leads C ℓ w G w' F' := by
  have hne := h.nonempty
  have h𝒩 := h.arithClosed
  have hle : ∀ a ∈ Cnd V B A e Y, ∀ b ∈ Cnd V B A e Y,
      ZFSet.pair a b ∈ codeLe V (aleph1In V) B A e Y ↔ a ⊆ b :=
    fun a ha b hb ↦ pair_mem_codeLe.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨ha, hb, h⟩⟩
  have hone : rndBinSeqs.{u} ∈ Cnd V B A e Y := mem_codeP.mpr ⟨rndBinSeqs_mem, .inl rfl⟩
  have hord : Preord (Cnd V B A e Y) (codeLe V (aleph1In V) B A e Y) :=
    ⟨fun a ha ↦ (hle a ha a ha).mpr fun _ h ↦ h, fun a ha b hb c hc h1 h2 ↦ (hle a ha c hc).mpr
      fun _ h ↦ (hle b hb c hc).mp h2 ((hle a ha b hb).mp h1 h)⟩
  have hD' : BoundedQSet.Open (Cnd V B A e Y) p D :=
    ⟨hD.sub, hD.down, fun r hr _ ↦ hD.dense r hr (codeP_subset hr)⟩
  set U₁ := U ∩ ZFSet.prod D ZFSet.omega with hU₁
  have hU₁N : U₁ ∈ N := by
    have := h.omega
    have h1 := prod_mem_submodel h.model hDN this
    have h2 := hs.table
    have h3 := sep_mem_model h.model h2 (R := fun z ↦ z ∈ ZFSet.prod D ZFSet.omega) (by bdef hne)
    convert h3 using 1
    ext z
    rw [ZFSet.mem_inter, ZFSet.mem_sep]
  have hU₁t : Tab C Ω (Cnd V B A e Y) U₁ w.length p := hs.tab.restrict hD.down
  have hTt (n c : ℕ) : Tab C Ω (Cnd V B A e Y) (shade (Cnd V B A e Y) T [] n c) n p :=
    (tab_shade hle hone hT).below (codeP_subset hs.cnd)
  -- A closed list of conditions, a row, and the tree of walks.
  obtain ⟨g', hg', hcl⟩ := exists_closed h hP hU₁N hTN hlN hs.list hs.conds
  obtain ⟨i, hiN, hi1, hi⟩ := exists_index S h hP hB hg' hcl.mem
  obtain ⟨L, hL⟩ := Filter.eventually_atTop.mp (ev_iff.mp (S.tower.1 _ h.model.height_mem i
    (ZFSet.mem_inter.mpr ⟨hiN, hi1⟩)))
  have hrow (j : ℕ) (hj : L ≤ j) : ZFSet.pair i (zfNat (ℓ.num j)) ∈ B :=
    hL _ (hj.trans (hℓ.mono.le_apply)) ((hℓ.marks _).mpr ⟨j, rfl⟩)
  have hO : Ar (reals N) (· ∈ {u | ∃ s, (u, s) ∈ G}) := .ex h𝒩 hs.family
  have hdec : ∀ u x y s, w <+: u → PartitionTight.Part x y → entOf (Cnd V B A e Y) A e U₁ T l g g'
      {q | q ∈ G ∧ w <+: q.1} (u ++ [x]) s y → decOf (Cnd V B A e Y) e U₁ T p g' (u.length + 1) y s
        (u ++ [y]) ∧ ∀ k ∈ s.2, ¬ (sysOf B e i g').dom s.1 k := by
    rintro u x y s hwu hxy ⟨a, ⟨ha, h0⟩, h1⟩
    refine ⟨⟨fun _ h ↦ (hs.att _ _ ha h0).1 (h1.sub h), fun t ht hts hf ↦ ?_⟩,
      fun k hk ↦ not_not.mpr (h1.off k hk)⟩
    have h2 := h1.dcd t ht hts hf
    rw [List.length_append, List.length_singleton] at h2
    exact both_last hU₁t hwu.length_le rfl hxy h2
  have hrich (n c : ℕ) (hn : w.length ≤ n) := rich_sysOf S hcl hi hl hU₁t hTt (c := c) hn
  have hQ := arith_sysOf h hP hg' hcl.mem hB hiN
  have hdA := arDec_decOf h hP hg' hcl.mem hU₁N hTN hs.mem
  obtain ⟨w₁, x, y, h1, h2, h3, h4, h5⟩ := advance (O := {u | ∃ s, (u, s) ∈ G}) h𝒩 hF hℓ.steep hO
    (fun u x hu ⟨s, hs'⟩ ↦ hs.pre u x s hs' hu) hs.meets hQ hdA
    (ar_entOf h hP hg' hcl.mem hU₁N hTN hlN hs.list (hs.family.and h𝒩
      (.listPrefix h𝒩 (.const w) .fst))) hrich
    (fun u s K K' hK ⟨a, ha, h1⟩ ↦ ⟨a, ha, h1.sub, h1.off, fun t ht hts hf ↦ by
      obtain ⟨h2, h3⟩ := ZFSet.mem_inter.mp (h1.dcd t ht hts hf)
      obtain ⟨h4, v, h5, h6, h7, h8⟩ := mem_shade.mp h3
      exact ZFSet.mem_inter.mpr ⟨h2, mem_shade.mpr ⟨h4, v, h5, h6, h7.trans hK, h8⟩⟩, h1.alm⟩)
    hdec
    (fun u ⟨s, hu⟩ hwu b hb m ↦ by
      obtain ⟨x, hx, ⟨a, F⟩, hG⟩ := hs.ext u s hu hwu b hb m
      have hwx : w <+: u ++ [x] := hwu.trans (List.prefix_append _ _)
      obtain ⟨h1, h2, h3⟩ := hs.att _ _ hG hwx
      obtain ⟨K, t, ht, h4⟩ := exists_enter (D := D) S hs.tab (hs.conds a) h1 h2 h3 hD' (T := T)
        (fun s hs' hsp ↦ by
          obtain ⟨s₁, hs₁, h5, h6⟩ := hT0 s hs'
          obtain ⟨s₂, hs₂, h7, v, hv, h8⟩ := hT.exists_length hord hone ⟨b, hb⟩ hs₁
            ((hle _ hs₁ _ hone).mpr (codeP_subset hs₁)) h6 (u ++ [x]).length
          exact ⟨s₂, hs₂, fun _ h ↦ h5 ((hle _ hs₂ _ hs₁).mp h7 h), v, hv, h8⟩)
        (fun s hs' s' hs'' hss v ↦ hT.down s hs' s' hs'' v
          ((hle _ hs' _ hone).mpr (codeP_subset hs')) ((hle _ hs'' _ hs').mpr hss)) hl
      obtain ⟨a₁, ha₁⟩ := hcl.old a
      obtain ⟨a', ha'⟩ := hcl.ext a₁ F (u ++ [x]) (u ++ [x]).length K ⟨t, ht, ha₁ ▸ h4⟩
      exact ⟨x, hx, ⟨_, hG⟩, (a', F), K, a, ⟨hG, hwx⟩, ha₁ ▸ ha'⟩) (max L w.length)
  -- The new stage.
  obtain ⟨a₀, ⟨ha₀, hwx⟩, hr⟩ := h4.ent
  obtain ⟨hd1, hd2⟩ := hdec w₁ x y (st y) h1 h4.part h4.ent
  have hlen : (w₁ ++ [y]).length = w₁.length + 1 := by simp
  have hwn : w.length ≤ w₁.length + 1 := h1.length_le.trans (Nat.le_succ _)
  have hstate {u : Node} (hu : u ∈ walk (sysOf B e i g')
      (decOf (Cnd V B A e Y) e U₁ T p g' (w₁.length + 1) y) (st y) (w₁ ++ [y])) :=
    walk_state hu hd1 hd2
  have hwle {u : Node} (hu : u ∈ walk (sysOf B e i g')
      (decOf (Cnd V B A e Y) e U₁ T p g' (w₁.length + 1) y) (st y) (w₁ ++ [y])) :=
    walk_le hu (fun _ _ h ↦ h) fun _ _ _ h h' _ hx ↦ h' (h hx)
  have hpos := (hrich _ y hwn).positive hlen.ge hd1 hd2
  refine ⟨cond g' (st y).1, w₁ ++ [y], both (Cnd V B A e Y) U₁ T (w₁.length + 1) y, g',
    walkFam (sysOf B e i g') (decOf (Cnd V B A e Y) e U₁ T p g' (w₁.length + 1) y) (st y)
      (w₁ ++ [y]), (st y).2,
    ⟨?_, hcl.mem _, both_mem h hP hU₁N hTN _ _, hg', ?_, ?_, hcl.mem, ?_, ?_, ?_, ?_⟩, ?_, hd1.1,
    ?_, ⟨hr.off, hr.alm, hd1.2, ?_, y, ?_⟩, ?_⟩
  · have := hP.seqs
    have := h.nat (st y).1
    exact sep_mem_model h.model hP.seqs (by bdef hne)
  · exact ar_walkFam h𝒩 hQ hdA _ _ _ _
  · rw [hlen]
    exact (hU₁t.inter (hTt _ y) hwn).below hd1.1
  · rintro u s' hu -
    obtain ⟨hw, rfl⟩ := mem_walkFam.mp hu
    clear hu
    rename' hw => hu
    obtain ⟨h6, h7⟩ := hstate hu
    exact ⟨(hwle hu).1, fun k hk ↦ not_not.mp (h7 k hk), h6.2⟩
  · rintro u s' hu h0 b hb m
    obtain ⟨hu, -⟩ := mem_walkFam.mp hu
    obtain ⟨z, hz, h6⟩ := hpos.ext u hu h0 b hb m
    exact ⟨z, hz, _, mem_walkFam.mpr ⟨h6, rfl⟩⟩
  · intro u z s' hu h0
    obtain ⟨hu, -⟩ := mem_walkFam.mp hu
    exact ⟨_, mem_walkFam.mpr ⟨walk_prefix hu (List.prefix_append _ _) h0, rfl⟩⟩
  · intro n
    obtain ⟨u, hu, h6⟩ := h5 n
    exact ⟨u, ⟨_, mem_walkFam.mpr ⟨hu, rfl⟩⟩, h6⟩
  · rintro u s' hu - hon
    obtain ⟨hw, rfl⟩ := mem_walkFam.mp hu
    clear hu
    rename' hw => hu
    refine ⟨(hwle hu).2, fun j hj hju ↦ walk_marks (Q := sysOf B e i g') hu hon
      (fun j hj ↦ hrow j (by omega)) hℓ.bound
      (fun k hk hkr ↦ ?_) hj hju⟩
    rw [hlen]
    exact (h4.bound k hk hkr).trans_lt ((h3 w₁.length y h1.length_le (by simp)).2.trans_lt
      (hℓ.bound _))
  · exact fun z hz ↦ (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hz).1).1
  · intro s _ u hsu
    exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hsu).1).2).1
  · intro s _ u hsu
    obtain ⟨-, v, -, h6, h7, h8⟩ := mem_shade.mp (ZFSet.mem_inter.mp hsu).2
    rw [hlen]
    exact ⟨v, h6, h7, h8⟩
  · refine ⟨h1.trans (List.prefix_append _ _), by have := h1.length_le; omega, h3, w₁ ++ [x], _,
      ha₀, hwx, h3.under ((Under.refl w.length w₁).append h4.part) le_rfl, by simp, rfl⟩

end TopologyByExample.Forcing.PartitionQSet
