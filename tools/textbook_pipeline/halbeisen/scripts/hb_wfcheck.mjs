#!/usr/bin/env node
// Dry check of a Halbeisen workflow script: parse it, check the meta literal and that every agent() call
// passes an explicit model, then run it against a mock harness (agents return schema-shaped stubs) with
// the given args. Usage: node scripts/hb_wfcheck.mjs pipeline/workflows/X.js [args.json] [--fail-mode MODE]
//   --fail-mode none|flags|unfaithful|erratum : how the stub agents answer (exercise the different branches).
//   flags: every array named flags/unproved gets one stub entry (structured flags take the first enum kind);
//   erratum: string enums answer 'suspected_erratum' where they allow it.
import fs from 'node:fs'

const [, , file, argsFile, ...rest] = process.argv
if (!file) { console.error('usage: hb_wfcheck.mjs SCRIPT [ARGS.json] [--fail-mode none|flags|unfaithful|erratum]'); process.exit(2) }
const failMode = rest[0] === '--fail-mode' ? rest[1] : 'none'
const src = fs.readFileSync(file, 'utf8')
if (!/^export const meta = \{/.test(src)) { console.error('FAIL: script must begin with `export const meta = {`'); process.exit(1) }

// meta must be a pure literal: evaluate it alone.
const metaEnd = src.indexOf('\n}\n')
const metaSrc = src.slice('export const meta = '.length, metaEnd + 2)
if (/\$\{|\.\.\.|\w\(/.test(metaSrc.replace(/'[^']*'/g, "''"))) { console.error('FAIL: meta is not a pure literal'); process.exit(1) }
const meta = Function(`return (${metaSrc})`)()
const phaseTitles = new Set((meta.phases || []).map(p => p.title))

// Every agent( call must carry model: 'haiku'|'sonnet'|'opus' in its options.
const calls = [...src.matchAll(/\bagent\(/g)].map(m => m.index)
let bad = 0
for (const i of calls) {
  const window = src.slice(i, i + 400)
  if (!/model: '(haiku|sonnet|opus)'/.test(window)) { bad++; console.error(`FAIL: agent() call without explicit model near offset ${i}: ${window.slice(0, 80)}`) }
}
if (/Date\.now\(\)|Math\.random\(\)|new Date\(\)/.test(src)) { console.error('FAIL: Date.now / Math.random / new Date used'); bad++ }
if (/\brequire\(|\bimport\s.*from\s|process\.|fs\./.test(src.slice(metaEnd))) { console.error('FAIL: Node API used in the body'); bad++ }

// Stub generator.
const TRUE_KEYS = new Set(['compiles', 'builds', 'check_ok', 'rerun', 'confident'])
function stub(schema, key) {
  if (!schema) return 'done'
  if (schema.enum) {
    if (failMode === 'unfaithful' && schema.enum.includes('fixed')) return 'fixed'
    if (failMode === 'erratum' && schema.enum.includes('suspected_erratum')) return 'suspected_erratum'
    return schema.enum[0]
  }
  switch (schema.type) {
    case 'object': {
      const o = {}
      for (const [k, v] of Object.entries(schema.properties || {})) o[k] = stub(v, k)
      return o
    }
    case 'array':
      if (failMode === 'flags' && (key === 'flags' || key === 'unproved')) return [schema.items && schema.items.type === 'object' ? stub(schema.items) : 'stub_flag']
      if (failMode === 'unfaithful' && key === 'problems') return ['stub problem']
      return []
    case 'boolean':
      if (key === 'faithful') return failMode !== 'unfaithful' && failMode !== 'erratum'
      if (key === 'file_missing') return false
      return TRUE_KEYS.has(key)
    case 'integer': return 0
    case 'string': return key === 'status' ? 'translated' : ''
    default: return null
  }
}

const stats = { agents: 0, byModel: {}, byPhase: {}, unknownPhases: new Set() }
async function agent(prompt, opts = {}) {
  if (typeof prompt !== 'string' || prompt.length < 50) throw new Error('agent prompt missing or too short')
  if (!opts.model) throw new Error('agent() without model')
  if (opts.phase && !phaseTitles.has(opts.phase)) stats.unknownPhases.add(opts.phase)
  if (/references\/|\.p[d]f\b/i.test(prompt)) throw new Error(`prompt mentions references/ or a PDF: ${opts.label}`)
  stats.agents++
  stats.byModel[opts.model] = (stats.byModel[opts.model] || 0) + 1
  stats.byPhase[opts.phase || '-'] = (stats.byPhase[opts.phase || '-'] || 0) + 1
  return stub(opts.schema)
}
async function pipeline(items, ...stages) {
  if (items.length > 4096) throw new Error('pipeline > 4096 items')
  return Promise.all(items.map(async (it, i) => {
    let prev = it
    for (const s of stages) { try { prev = await s(prev, it, i) } catch (e) { console.error('stage threw:', e.message); return null } }
    return prev
  }))
}
async function parallel(thunks) { return Promise.all(thunks.map(t => t().catch(() => null))) }
const logs = []
const log = m => logs.push(m)
const phase = t => { if (!phaseTitles.has(t)) stats.unknownPhases.add(t) }
const args = argsFile ? JSON.parse(fs.readFileSync(argsFile, 'utf8')) : undefined
const budget = { total: null, spent: () => 0, remaining: () => Infinity }

const body = src.replace(/^export const meta = /, 'const meta = ')
const AsyncFunction = (async () => {}).constructor
let fn
try { fn = new AsyncFunction('agent', 'pipeline', 'parallel', 'phase', 'log', 'args', 'budget', body) }
catch (e) { console.error('FAIL: parse error:', e.message); process.exit(1) }
if (!argsFile) { console.log(`PARSE OK ${file} (${calls.length} agent() call sites)`); process.exit(bad ? 1 : 0) }
const ret = await fn(agent, pipeline, parallel, phase, log, args, budget)
if (stats.unknownPhases.size) console.error(`WARN: phases not in meta: ${[...stats.unknownPhases].join(', ')}`)
console.log(JSON.stringify({ ok: !bad, file, failMode, agents: stats.agents, byModel: stats.byModel, byPhase: stats.byPhase, logs, returnKeys: ret && typeof ret === 'object' ? Object.keys(ret) : ret }, null, 1))
if (stats.agents > 1000) { console.error('FAIL: more than 1000 agents'); process.exit(1) }
process.exit(bad ? 1 : 0)
